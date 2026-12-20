import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17t): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17t

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17t_Lib_bdb_py_Breakpoint___init___code : Code :=
{
  name := "__init__"
  qualname := "Breakpoint.__init__"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["funcname", "func_first_executable_line", "file", "line", "temporary", "cond", "enabled", "ignore", "hits", "Breakpoint", "next", "number", "bpbynumber", "append", "bplist"]
  localsplusnames := #["self", "file", "line", "temporary", "cond", "funcname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_bdb_py_Breakpoint___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg5 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.setAttr ctx (arg0) "funcname" (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 rt12 rt14 rt16 rt17 rt20 rt21 rt22 rt24 rt28 rt29 rt32 rt33 rt36 rt37 rt41 : Rt) (arg5 arg0 arg1 arg2 arg3 arg4 g10 a13 g15 a18 res19 a23 m25 self26 call27 a30 a34 res35 m38 self39 call40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "funcname" (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "func_first_executable_line" (.none) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "temporary" (arg3) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "cond" (arg4) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "enabled" (.bool true) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "ignore" (Val.int 0) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "hits" (Val.int 0) (rt8) = .ok () rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "Breakpoint" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "next" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "number" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Breakpoint" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "next" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (a18) (Val.int 1) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.setAttr ctx (g15) "next" (res19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "bpbynumber" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "append" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg0]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok a30 rt29) →
    (∀ ctx, om.contains ctx (a30) (.ref (rt28).heap.size) (rt29) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.binaryOp ctx 26 (a34) (.ref (rt33).heap.size) ({ rt33 with heap := (rt33).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res35 rt36) →
    (∀ ctx, om.getMethod ctx (res35) "append" (rt36) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [arg0]) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 rt12 rt14 rt16 rt17 rt20 rt21 rt22 rt24 rt28 rt29 rt32 rt33 rt35 : Rt) (arg5 arg0 arg1 arg2 arg3 arg4 g10 a13 g15 a18 res19 a23 m25 self26 call27 a30 a34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "funcname" (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "func_first_executable_line" (.none) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "temporary" (arg3) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "cond" (arg4) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "enabled" (.bool true) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "ignore" (Val.int 0) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "hits" (Val.int 0) (rt8) = .ok () rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "Breakpoint" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "next" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "number" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Breakpoint" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "next" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (a18) (Val.int 1) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.setAttr ctx (g15) "next" (res19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "bpbynumber" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "append" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg0]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok a30 rt29) →
    (∀ ctx, om.contains ctx (a30) (.ref (rt28).heap.size) (rt29) = .ok false rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" ({ rt32 with heap := (rt32).heap.push (.list ([arg0] : List Val).toArray) }) = .ok a34 rt33) →
    (∀ ctx, om.setItem ctx (a34) (.ref (rt33).heap.size) (.ref (rt32).heap.size) ({ rt33 with heap := (rt33).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_Breakpoint___init___wp : w17t_Lib_bdb_py_Breakpoint___init___spec := by
  unfold w17t_Lib_bdb_py_Breakpoint___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_code : Code :=
{
  name := "clearBreakpoints"
  qualname := "Breakpoint.clearBreakpoints"
  flags := 134217731
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (1)]
  names := #["Breakpoint", "next", "bplist", "bpbynumber"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt6 rt8 rt9 rt11 rt12 : Rt) (g1 mp4 g7 g10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.setAttr ctx (g1) "next" (Val.int 1) (rt2) = .ok () rt3) →
    (mkDict (rt3) = .ok mp4 rt5) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp4) : RM Unit) (rt5) = .ok () rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Breakpoint" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.setAttr ctx (g7) "bplist" (mp4) (rt8) = .ok () rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) } → loadGlobal e "Breakpoint" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.setAttr ctx (g10) "bpbynumber" (.ref (rt9).heap.size) (rt11) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_wp : w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_spec := by
  unfold w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_bdb_py_Breakpoint_deleteMe_code : Code :=
{
  name := "deleteMe"
  qualname := "Breakpoint.deleteMe"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Delete the breakpoint from the list associated to a file:line.\n\nIf it is the last breakpoint in that position, it also deletes\nthe entry for the file:line.\n"]
  names := #["file", "line", "bpbynumber", "number", "bplist", "remove"]
  localsplusnames := #["self", "index"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_bdb_py_Breakpoint_deleteMe_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_deleteMe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "file" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt10 rt13 rt14 rt18 rt19 rt22 rt24 : Rt) (arg0 a2 a4 a6 a8 a11 res12 m15 self16 call17 a20 res21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_deleteMe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "file" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "line" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "bpbynumber" ({ rt3 with heap := (rt3).heap.push (.tuple ([a2, a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "number" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.setItem ctx (a6) (a8) (.none) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (.ref (rt3).heap.size) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.getMethod ctx (res12) "remove" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg0]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (.ref (rt3).heap.size) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.isTrue ctx (res21) (rt22) = .ok true rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt10 rt13 rt14 rt18 rt19 rt22 rt24 rt25 rt27 : Rt) (arg0 a2 a4 a6 a8 a11 res12 m15 self16 call17 a20 res21 a26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_deleteMe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "file" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "line" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "bpbynumber" ({ rt3 with heap := (rt3).heap.push (.tuple ([a2, a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "number" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.setItem ctx (a6) (a8) (.none) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (.ref (rt3).heap.size) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.getMethod ctx (res12) "remove" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg0]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (.ref (rt3).heap.size) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.isTrue ctx (res21) (rt22) = .ok false rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "bplist" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.delItem ctx (a26) (.ref (rt3).heap.size) (rt25) = .ok () rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_Breakpoint_deleteMe_wp : w17t_Lib_bdb_py_Breakpoint_deleteMe_spec := by
  unfold w17t_Lib_bdb_py_Breakpoint_deleteMe_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_bdb_py_Breakpoint_enable_code : Code :=
{
  name := "enable"
  qualname := "Breakpoint.enable"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Mark the breakpoint as enabled."]
  names := #["enabled"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_bdb_py_Breakpoint_enable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_enable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "enabled" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_enable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "enabled" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_Breakpoint_enable_wp : w17t_Lib_bdb_py_Breakpoint_enable_spec := by
  unfold w17t_Lib_bdb_py_Breakpoint_enable_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_bdb_py_Breakpoint_disable_code : Code :=
{
  name := "disable"
  qualname := "Breakpoint.disable"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Mark the breakpoint as disabled."]
  names := #["enabled"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_bdb_py_Breakpoint_disable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_disable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "enabled" (.bool false) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_disable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "enabled" (.bool false) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_Breakpoint_disable_wp : w17t_Lib_bdb_py_Breakpoint_disable_spec := by
  unfold w17t_Lib_bdb_py_Breakpoint_disable_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_bdb_py_Breakpoint_bpprint_code (k_1 : Val) : Code :=
{
  name := "bpprint"
  qualname := "Breakpoint.bpprint"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Print the output of bpformat().\n\nThe optional out argument directs where the output is sent\nand defaults to standard output.\n", k_1]
  names := #["sys", "stdout", "print", "bpformat"]
  localsplusnames := #["self", "out"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_bdb_py_Breakpoint_bpprint_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_bpprint_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt14 : Rt) (k_1 arg1 g1 a4 g5 arg0 m8 self9 call10 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_bpprint_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stdout" (rt2) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "print" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getMethod ctx (arg0) "bpformat" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (kwNames (k_1) (rt11) = .ok kw12 (rt11)) →
    (methodParts (g5) (rt11) = .ok none (rt11)) →
    (isFunction (g5) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call10, a4]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_bpprint_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 22 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 : Rt) (k_1 arg1 g1 arg0 m4 self5 call6 callkw9 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_Breakpoint_bpprint_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "bpformat" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (kwNames (k_1) (rt7) = .ok kw8 (rt7)) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6, arg1]) kw8 (rt7) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_Breakpoint_bpprint_wp : w17t_Lib_bdb_py_Breakpoint_bpprint_spec := by
  unfold w17t_Lib_bdb_py_Breakpoint_bpprint_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_bdb_py_effective_code (k_1 : Val) : Code :=
{
  name := "effective"
  qualname := "effective"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return (active breakpoint, delete temporary flag) or (None, None) as\nbreakpoint to act upon.\n\nThe \"active breakpoint\" is the first entry in bplist[line, file] (which\nmust exist) that is enabled, for which checkfuncname is True, and that\nhas neither a False condition nor a positive ignore count.  The flag,\nmeaning that a temporary breakpoint should be deleted, is False only\nwhen the condiion cannot be evaluated (in which case, ignore count is\nignored).\n\nIf no such entry exists, then (None, None) is returned.\n", k_1]
  names := #["Breakpoint", "bplist", "enabled", "checkfuncname", "hits", "cond", "ignore", "eval", "f_globals", "f_locals"]
  localsplusnames := #["file", "line", "frame", "possibles", "b", "val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 3 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 239 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 66 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 129 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 232 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 241 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 38, 65, 29, 68, 18, 4, 196, 5, 3, 68, 18, 4, 196, 18, 6, 68, 29, 7]
}

def w17t_Lib_bdb_py_effective_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_effective_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 : Rt) (k_1 g1 a4 arg0 arg1 res5 it7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_effective_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "bplist" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok res5 rt6) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (res5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (k_1) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt13 rt16 rt17 : Rt) (k_1 g1 a4 arg0 arg1 res5 it7 idx8 item10 idx11 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_effective_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "bplist" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok res5 rt6) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (res5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item10) "enabled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    ((rt16).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (k_1) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt13 rt16 rt18 rt20 rt22 rt23 : Rt) (k_1 g1 a4 arg0 arg1 res5 it7 idx8 item10 idx11 a14 g17 arg2 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_effective_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "bplist" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok res5 rt6) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (res5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item10) "enabled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "checkfuncname" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [item10, arg2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    ((rt22).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt22) = .ok none rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (k_1) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt13 rt16 rt18 rt20 rt22 rt23 rt26 rt27 rt28 rt31 rt33 rt34 rt36 rt38 rt41 rt43 rt44 : Rt) (k_1 g1 a4 arg0 arg1 res5 it7 idx8 item10 idx11 a14 g17 arg2 call19 a24 res25 a29 g32 a35 a37 a39 call40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_bdb_py_effective_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "bplist" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok res5 rt6) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (res5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item10) "enabled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "checkfuncname" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [item10, arg2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (item10) "hits" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.binaryOp ctx 13 (a24) (Val.int 1) (rt23) = .ok res25 rt26) →
    (∀ ctx, om.setAttr ctx (item10) "hits" (res25) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (item10) "cond" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.isTrue ctx (a29) (rt28) = .ok true rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "eval" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (item10) "cond" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (arg2) "f_globals" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.getAttr ctx (arg2) "f_locals" (rt36) = .ok a39 rt38) →
    (methodParts (g32) (rt38) = .ok none (rt38)) →
    (isFunction (g32) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [a35, a37, a39]) [] (rt38) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call40) (rt41) = .ok false rt43) →
    ((rt43).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt43) = .ok none rt44) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (k_1) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 })

theorem w17t_Lib_bdb_py_effective_wp : w17t_Lib_bdb_py_effective_spec := by
  unfold w17t_Lib_bdb_py_effective_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_cmd_py_Cmd___init___code : Code :=
{
  name := "__init__"
  qualname := "Cmd.__init__"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Instantiate a line-oriented interpreter framework.\n\nThe optional argument 'completekey' is the readline name of a\ncompletion key; it defaults to the Tab key. If completekey is\nnot None and the readline module is available, command completion\nis done automatically. The optional arguments stdin and stdout\nspecify alternate input and output file objects; if not specified,\nsys.stdin and sys.stdout are used.\n\n"]
  names := #["stdin", "sys", "stdout", "cmdqueue", "completekey"]
  localsplusnames := #["self", "completekey", "stdin", "stdout"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 21 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 21 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_cmd_py_Cmd___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "stdin" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt8 rt10 rt11 rt12 : Rt) (arg2 g1 a4 arg0 arg3 g6 a9 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd___init___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stdin" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "stdin" (a4) (rt3) = .ok () rt5) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "sys" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "stdout" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "stdout" (a9) (rt8) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "cmdqueue" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "completekey" (arg1) (rt11) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt6 rt7 rt8 : Rt) (arg2 g1 a4 arg0 arg3 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd___init___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stdin" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "stdin" (a4) (rt3) = .ok () rt5) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "stdout" (arg3) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "cmdqueue" (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "completekey" (arg1) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt8 : Rt) (arg2 arg0 arg3 g2 a5 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "stdin" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "stdout" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "stdout" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "cmdqueue" (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "completekey" (arg1) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 : Rt) (arg2 arg0 arg3 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "stdin" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "stdout" (arg3) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "cmdqueue" (.ref (rt2).heap.size) ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "completekey" (arg1) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17t_Lib_cmd_py_Cmd___init___wp : w17t_Lib_cmd_py_Cmd___init___spec := by
  unfold w17t_Lib_cmd_py_Cmd___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_cmd_py_Cmd_parseline_code (k_3 : Val) : Code :=
{
  name := "parseline"
  qualname := "Cmd.parseline"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Parse the line into a command name and a string containing\nthe arguments.  Returns a tuple containing (command, args, line).\n'command' and 'args' may be None if the line couldn't be parsed.\n", .str "?", .str "help ", k_3, .str "!", .str "do_shell", .str "shell "]
  names := #["strip", "hasattr", "len", "identchars"]
  localsplusnames := #["self", "line", "i", "n", "cmd", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 54 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 50 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_BACKWARD, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 84 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_cmd_py_Cmd_parseline_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd_parseline_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "strip" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (k_3 arg1 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_cmd_py_Cmd_parseline_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "strip" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.ref (rt7).heap.size) { { rt7 with heap := (rt7).heap.push (.tuple ([.none, .none, call4] : List Val).toArray) } with pyRecursionRemaining := ({ rt7 with heap := (rt7).heap.push (.tuple ([.none, .none, call4] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17t_Lib_cmd_py_Cmd_parseline_wp : w17t_Lib_cmd_py_Cmd_parseline_spec := by
  unfold w17t_Lib_cmd_py_Cmd_parseline_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_code_py_InteractiveInterpreter___init___code : Code :=
{
  name := "__init__"
  qualname := "InteractiveInterpreter.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Constructor.\n\nThe optional 'locals' argument specifies a mapping to use as the\nnamespace in which code will be executed; it defaults to a newly\ncreated dictionary with key \"__name__\" set to \"__console__\" and\nkey \"__doc__\" set to None.\n\n", .str "__name__", .str "__console__", .str "__doc__"]
  names := #["locals", "CommandCompiler", "compile"]
  localsplusnames := #["self", "locals"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_MAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_code_py_InteractiveInterpreter___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (arg1 mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e ([(.str "__name__"), (.str "__console__"), (.str "__doc__"), (.none)]) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "locals" (mp1) (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 13 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt6 rt8 rt9 : Rt) (arg1 mp1 arg0 g5 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e ([(.str "__name__"), (.str "__console__"), (.str "__doc__"), (.none)]) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "locals" (mp1) (rt3) = .ok () rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "CommandCompiler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "compile" (call7) (rt8) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "locals" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 : Rt) (arg1 arg0 g2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "locals" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "CommandCompiler" r = .ok g2 { r with rt := rt3 }) →
    (methodParts (g2) (rt3) = .ok none (rt3)) →
    (isFunction (g2) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) []) [] (rt3) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "compile" (call4) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17t_Lib_code_py_InteractiveInterpreter___init___wp : w17t_Lib_code_py_InteractiveInterpreter___init___spec := by
  unfold w17t_Lib_code_py_InteractiveInterpreter___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_code_py_InteractiveInterpreter_runsource_code (k_1 : Val) : Code :=
{
  name := "runsource"
  qualname := "InteractiveInterpreter.runsource"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Compile and run some source in the interpreter.\n\nArguments are as for compile_command().\n\nOne of several things can happen:\n\n1) The input is incorrect; compile_command() raised an\nexception (usually SyntaxError).  A syntax traceback will be\nprinted by calling the showsyntaxerror() method.\n\n2) The input is incomplete, and more input is required;\ncompile_command() returned None.  Nothing happens.\n\n3) The input is complete; compile_command() returned a code\nobject.  The code is executed by calling self.runcode() (which\nalso handles run-time exceptions, except for SystemExit).\n\nThe return value is True in case 2, False in the other cases (unless\nan exception is raised).  The return value can be used to\ndecide whether to use sys.ps1 or sys.ps2 to prompt the next\nline.\n\n", k_1]
  names := #["compile", "Exception", "showsyntaxerror", "runcode"]
  localsplusnames := #["self", "source", "filename", "symbol", "code"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 33 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 18, 46, 0, 174, 29, 65, 15, 3, 193, 14, 1, 65, 15, 3]
}

def w17t_Lib_code_py_InteractiveInterpreter_runsource_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (k_1 arg0 m2 self3 arg1 arg2 arg3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter_runsource_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "compile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.bool true) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (k_1 arg0 m2 self3 arg1 arg2 arg3 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter_runsource_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "compile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (call4 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "runcode" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [call4]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.bool false) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt13 : Rt) (k_1 arg0 ev1 g3 m9 self10 arg2 arg1 callkw12 : Val) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter_runsource_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "compile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "showsyntaxerror" (rt7) = .ok (m9, self10) rt8) →
    (kwNames (k_1) (rt8) = .ok kw11 (rt8)) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg2, arg1]) kw11 (rt8) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt13) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt13)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_1 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveInterpreter_runsource_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "compile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17t_Lib_code_py_InteractiveInterpreter_runsource_wp : w17t_Lib_code_py_InteractiveInterpreter_runsource_spec := by
  unfold w17t_Lib_code_py_InteractiveInterpreter_runsource_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_code_py_InteractiveConsole_interact_code : Code :=
{
  name := "interact"
  qualname := "InteractiveConsole.interact"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 12
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "Closely emulate the interactive Python console.\n\nThe optional banner argument specifies the banner to print\nbefore the first interaction; by default it prints a banner\nsimilar to the one printed by the real Python interpreter,\nfollowed by the current class name in parentheses (so as not\nto confuse this with the real interpreter -- since it's so\nclose!).\n\nThe optional exitmsg argument specifies the exit message\nprinted when exiting. Pass the empty string to suppress\nprinting an exit message. If exitmsg is not given or None,\na default message is printed.\n\n", .str ">>> ", .str "... ", .str "Type \"help\", \"copyright\", \"credits\" or \"license\" for more information.", .str "Python ", .str " on ", .str "\n", .str "\n(", .str ")\n", .str "%s\n", .str "exit", .str "quit", .str "\nKeyboardInterrupt\n", .str "now exiting %s...\n"]
  names := #["sys", "ps1", "AttributeError", "ps2", "write", "version", "platform", "__class__", "__name__", "str", "local_exit", "hasattr", "builtins", "exit", "Quitter", "quit", "raw_input", "push", "EOFError", "KeyboardInterrupt", "resetbuffer", "SystemExit"]
  localsplusnames := #["self", "banner", "exitmsg", "delete_ps1_after", "delete_ps2_after", "cprt", "more", "_exit", "_quit", "prompt", "line", "e"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .BUILD_STRING, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 41 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 117 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .JUMP_FORWARD, arg := 16 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .JUMP_BACKWARD, arg := 80 }, { op := .CACHE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 141 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 4 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 153 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_FORWARD, arg := 113 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 225 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 11 }, { op := .DELETE_FAST, arg := 11 }, { op := .JUMP_FORWARD, arg := 10 }, { op := .LOAD_FAST, arg := 11 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 11 }, { op := .DELETE_FAST, arg := 11 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_FAST, arg := 7 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 8 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DELETE_ATTR, arg := 1 }, { op := .LOAD_FAST, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DELETE_ATTR, arg := 3 }, { op := .LOAD_FAST, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 13 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_FAST, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 7 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 8 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DELETE_ATTR, arg := 1 }, { op := .LOAD_FAST, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DELETE_ATTR, arg := 3 }, { op := .LOAD_FAST, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 13 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_FAST, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 18, 70, 7, 0, 150, 18, 70, 38, 0, 196, 55, 1, 75, 35, 0, 196, 57, 41, 71, 39, 0, 197, 35, 17, 71, 5, 0, 197, 52, 17, 71, 39, 0, 198, 5, 2, 75, 35, 0, 198, 7, 24, 70, 35, 3, 198, 34, 1, 70, 35, 3, 198, 38, 24, 71, 2, 3, 199, 1, 1, 71, 2, 3, 199, 5, 28, 71, 36, 3, 199, 33, 1, 71, 39, 0, 199, 34, 1, 75, 35, 0, 199, 35, 1, 71, 36, 3, 199, 36, 3, 71, 39, 0, 199, 39, 46, 73, 17, 3, 200, 21, 3, 75, 35, 0, 200, 24, 10, 73, 17, 3, 200, 34, 35, 73, 12, 3, 201, 5, 5, 75, 35, 0, 201, 10, 2, 73, 12, 3, 201, 12, 5, 73, 17, 3, 201, 17, 3, 75, 35, 0, 203, 35, 66, 13, 77, 48, 3]
}

def w17t_Lib_code_py_InteractiveConsole_interact_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveConsole_interact_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }

theorem w17t_Lib_code_py_InteractiveConsole_interact_wp : w17t_Lib_code_py_InteractiveConsole_interact_spec := by
  unfold w17t_Lib_code_py_InteractiveConsole_interact_spec
  intros
  bytecode_wp


def w17t_Lib_code_py_InteractiveConsole_push_code (k_2 : Val) : Code :=
{
  name := "push"
  qualname := "InteractiveConsole.push"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Push a line to the interpreter.\n\nThe line should not have a trailing newline; it may have\ninternal newlines.  The line is appended to a buffer and the\ninterpreter's runsource() method is called with the\nconcatenated contents of the buffer as source.  If this\nindicates that the command was executed or invalid, the buffer\nis reset; otherwise, the command is incomplete, and the buffer\nis left as it was after the line was appended.  The return\nvalue is 1 if more input is required, 0 if the line was dealt\nwith in some way (this is the same as runsource()).\n\n", .str "\n", k_2]
  names := #["buffer", "append", "join", "filename", "runsource", "resetbuffer"]
  localsplusnames := #["self", "line", "filename", "_symbol", "source", "more"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 66 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_code_py_InteractiveConsole_push_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveConsole_push_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt11 rt14 rt15 rt17 rt22 rt24 : Rt) (k_2 arg0 a2 m4 self5 arg1 call6 m9 self10 a12 call13 arg2 a16 m18 self19 arg3 callkw21 : Val) (kw20 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveConsole_push_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "filename" (rt14) = .ok a16 rt15) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "runsource" (rt15) = .ok (m18, self19) rt17) →
    (kwNames (k_2) (rt17) = .ok kw20 (rt17)) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call13, a16, arg3]) kw20 (rt17) = .ok callkw21 rt22) →
    (rt22.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callkw21) (rt22) = .ok true rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (callkw21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt11 rt14 rt15 rt17 rt22 rt24 rt25 rt29 : Rt) (k_2 arg0 a2 m4 self5 arg1 call6 m9 self10 a12 call13 arg2 a16 m18 self19 arg3 callkw21 m26 self27 call28 : Val) (kw20 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveConsole_push_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "filename" (rt14) = .ok a16 rt15) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "runsource" (rt15) = .ok (m18, self19) rt17) →
    (kwNames (k_2) (rt17) = .ok kw20 (rt17)) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call13, a16, arg3]) kw20 (rt17) = .ok callkw21 rt22) →
    (rt22.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callkw21) (rt22) = .ok false rt24) →
    (∀ ctx, om.getMethod ctx (arg0) "resetbuffer" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (callkw21) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt11 rt14 rt15 rt20 rt22 : Rt) (k_2 arg0 a2 m4 self5 arg1 call6 m9 self10 a12 call13 arg2 m16 self17 arg3 callkw19 : Val) (kw18 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveConsole_push_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "runsource" (rt14) = .ok (m16, self17) rt15) →
    (kwNames (k_2) (rt15) = .ok kw18 (rt15)) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [call13, arg2, arg3]) kw18 (rt15) = .ok callkw19 rt20) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callkw19) (rt20) = .ok true rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (callkw19) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt11 rt14 rt15 rt20 rt22 rt23 rt27 : Rt) (k_2 arg0 a2 m4 self5 arg1 call6 m9 self10 a12 call13 arg2 m16 self17 arg3 callkw19 m24 self25 call26 : Val) (kw18 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_InteractiveConsole_push_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "runsource" (rt14) = .ok (m16, self17) rt15) →
    (kwNames (k_2) (rt15) = .ok kw18 (rt15)) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [call13, arg2, arg3]) kw18 (rt15) = .ok callkw19 rt20) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callkw19) (rt20) = .ok false rt22) →
    (∀ ctx, om.getMethod ctx (arg0) "resetbuffer" (rt22) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (callkw19) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17t_Lib_code_py_InteractiveConsole_push_wp : w17t_Lib_code_py_InteractiveConsole_push_spec := by
  unfold w17t_Lib_code_py_InteractiveConsole_push_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_code_py_Quitter___init___code : Code :=
{
  name := "__init__"
  qualname := "Quitter.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "win32", .str "Ctrl-Z plus Return", .str "Ctrl-D (i.e. EOF)"]
  names := #["name", "sys", "platform", "eof"]
  localsplusnames := #["self", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_code_py_Quitter___init___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_Quitter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w17t_Lib_code_py_Quitter___init___wp : w17t_Lib_code_py_Quitter___init___spec := by
  unfold w17t_Lib_code_py_Quitter___init___spec
  intros
  bytecode_wp


def w17t_Lib_code_py_interact_code (k_1 : Val) : Code :=
{
  name := "interact"
  qualname := "interact"
  flags := 67108867
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Closely emulate the interactive Python interpreter.\n\nThis is a backwards compatible interface to the InteractiveConsole\nclass.  When readfunc is not specified, it attempts to import the\nreadline module to enable GNU readline if it is available.\n\nArguments (all optional, all default to None):\n\nbanner -- passed to InteractiveConsole.interact()\nreadfunc -- if not None, replaces InteractiveConsole.raw_input()\nlocal -- passed to InteractiveInterpreter.__init__()\nexitmsg -- passed to InteractiveConsole.interact()\nlocal_exit -- passed to InteractiveConsole.__init__()\n\n", k_1]
  names := #["InteractiveConsole", "raw_input", "readline", "ImportError", "interact"]
  localsplusnames := #["banner", "readfunc", "local", "exitmsg", "local_exit", "console", "readline"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 21 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 5 }, { op := .NOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 10 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 32 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[154, 4, 49, 0, 177, 11, 63, 3, 190, 1, 63, 3]
}

def w17t_Lib_code_py_interact_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_interact_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "InteractiveConsole" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt7 rt8 rt12 : Rt) (k_1 g1 arg2 arg4 callkw4 arg1 mod6 m9 self10 arg0 arg3 call11 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_interact_code k_1) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "InteractiveConsole" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, arg4]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (arg1 = .none) →
    (∀ ctx (fr : Frame), om.importName ctx fr "readline" (.none) (Val.int 0) (rt5) = .ok mod6 rt7) →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw4) "interact" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg0, arg3]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt6 rt7 rt11 : Rt) (k_1 g1 arg2 arg4 callkw4 arg1 m8 self9 arg0 arg3 call10 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_code_py_interact_code k_1) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "InteractiveConsole" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, arg4]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (callkw4) "raw_input" (arg1) (rt5) = .ok () rt6) →
    (∀ ctx, om.getMethod ctx (callkw4) "interact" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg0, arg3]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17t_Lib_code_py_interact_wp : w17t_Lib_code_py_interact_spec := by
  unfold w17t_Lib_code_py_interact_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_compileall_py_compile_dir_code (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (k_12 : Val) : Code :=
{
  name := "compile_dir"
  qualname := "compile_dir"
  flags := 67108867
  argcount := 10
  posonlyargcount := 0
  kwonlyargcount := 4
  nlocalsplus := 23
  ncellvars := 0
  nfreevars := 0
  stacksize := 19
  consts := #[.str "Byte-compile all modules in the given directory tree.\n\nArguments (only dir is required):\n\ndir:       the directory to byte-compile\nmaxlevels: maximum recursion level (default `sys.getrecursionlimit()`)\nddir:      the directory that will be prepended to the path to the\n           file as it is compiled into each byte-code file.\nforce:     if True, force compilation, even if timestamps are up-to-date\nquiet:     full output with False or 0, errors only with 1,\n           no output with 2\nlegacy:    if True, produce legacy pyc paths instead of PEP 3147 paths\noptimize:  int or list of optimization levels or -1 for level of\n           the interpreter. Multiple levels leads to multiple compiled\n           files each with one optimization level.\nworkers:   maximum number of parallel workers\ninvalidation_mode: how the up-to-dateness of the pyc will be checked\nstripdir:  part of path to left-strip from source file path\nprependdir: path to prepend to beginning of original file path, applied\n           after stripdir\nlimit_sl_dest: ignore symlinks if they are pointing outside of\n               the defined path\nhardlink_dupes: hardlink duplicated pyc files\n", .str "Destination dir (ddir) cannot be used in combination with stripdir or prependdir", .str "workers must be greater or equal to 0", k_3, k_4, k_5, .str "fork", .str "forkserver", k_8, k_9, k_10, k_11, k_12]
  names := #["ValueError", "concurrent.futures.process", "_check_system_limits", "concurrent.futures", "ProcessPoolExecutor", "NotImplementedError", "sys", "getrecursionlimit", "_walk_dir", "multiprocessing", "get_start_method", "get_context", "map", "partial", "compile_file", "min"]
  localsplusnames := #["dir", "maxlevels", "ddir", "force", "rx", "quiet", "legacy", "optimize", "workers", "invalidation_mode", "stripdir", "prependdir", "limit_sl_dest", "hardlink_dupes", "ProcessPoolExecutor", "_check_system_limits", "files", "success", "multiprocessing", "mp_context", "executor", "results", "file"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST, arg := 2 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .IMPORT_NAME, arg := 6 }, { op := .IMPORT_FROM, arg := 2 }, { op := .STORE_FAST, arg := 15 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .IMPORT_NAME, arg := 14 }, { op := .IMPORT_FROM, arg := 4 }, { op := .STORE_FAST, arg := 14 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 147 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .POP_JUMP_IF_NONE, arg := 143 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 38 }, { op := .STORE_FAST, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 19 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 19 }, { op := .LOAD_FAST, arg := 8 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 20 }, { op := .LOAD_FAST_BORROW, arg := 20 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 13 }, { op := .LOAD_CONST, arg := 9 }, { op := .CALL_KW, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 21 }, { op := .LOAD_GLOBAL, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 21 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 11 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 17 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 16 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 22 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 22 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 103 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 171 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 13 }, { op := .LOAD_CONST, arg := 12 }, { op := .CALL_KW, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 17 }, { op := .JUMP_BACKWARD, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_FAST, arg := 8 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 249 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 17 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 5, 7, 68, 60, 0, 195, 16, 57, 69, 15, 5, 196, 60, 13, 69, 12, 3, 197, 11, 1, 69, 12, 3, 197, 15, 11, 69, 32, 9]
}

def w17t_Lib_compileall_py_compile_dir_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg8 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[8]? = some arg8 →
    (14 < f.fast.size) →
    (arg2 = .none) →
    (∀ ctx, evalCompareOp om ctx 18 (arg8) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 39 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg10 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[10]? = some arg10 →
    (14 < f.fast.size) →
    (arg2 ≠ .none) →
    (arg10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "ValueError" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 16 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg10 g1 call3 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[10]? = some arg10 →
    (14 < f.fast.size) →
    (arg2 ≠ .none) →
    (arg10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "ValueError" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "Destination dir (ddir) cannot be used in combination with stripdir or prependdir"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call3) (Val.null) (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 26 } (ev5) (rt6))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg10 arg11 arg0 arg8 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    f.fast[8]? = some arg8 →
    f.fast[10]? = some arg10 →
    f.fast[11]? = some arg11 →
    (14 < f.fast.size) →
    (arg2 ≠ .none) →
    (arg10 = .none) →
    (arg11 = .none) →
    (10 < f.fast.size) →
    (11 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, evalCompareOp om ctx 18 (arg8) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 39 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg10 arg11 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[10]? = some arg10 →
    f.fast[11]? = some arg11 →
    (14 < f.fast.size) →
    (arg2 ≠ .none) →
    (arg10 = .none) →
    (arg11 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "ValueError" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 16 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg10 arg11 g1 call3 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[10]? = some arg10 →
    f.fast[11]? = some arg11 →
    (14 < f.fast.size) →
    (arg2 ≠ .none) →
    (arg10 = .none) →
    (arg11 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "ValueError" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "Destination dir (ddir) cannot be used in combination with stripdir or prependdir"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call3) (Val.null) (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 26 } (ev5) (rt6)))

theorem w17t_Lib_compileall_py_compile_dir_wp : w17t_Lib_compileall_py_compile_dir_spec := by
  unfold w17t_Lib_compileall_py_compile_dir_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_compileall_py_compile_path_code (k_2 : Val) : Code :=
{
  name := "compile_path"
  qualname := "compile_path"
  flags := 67108867
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 13
  consts := #[.str "Byte-compile all module on sys.path.\n\nArguments (all optional):\n\nskip_curdir: if true, skip current directory (default True)\nmaxlevels:   max recursion level (default 0)\nforce: as for compile_dir() (default False)\nquiet: as for compile_dir() (default 0)\nlegacy: as for compile_dir() (default False)\noptimize: as for compile_dir() (default -1)\ninvalidation_mode: as for compiler_dir()\n", .str "Skipping current directory", k_2]
  names := #["sys", "path", "os", "curdir", "print", "compile_dir"]
  localsplusnames := #["skip_curdir", "maxlevels", "force", "quiet", "legacy", "optimize", "invalidation_mode", "success", "dir"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 91 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 7 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .JUMP_BACKWARD, arg := 93 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_compileall_py_compile_path_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_path_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (k_2 g1 a4 it5 idx6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_path_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ e c, (getIterStack e c (a4) : RM (List Val)) (rt3) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok none rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.bool true) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt12 rt14 rt16 rt18 rt21 rt22 : Rt) (k_2 g1 a4 it5 idx6 item8 idx9 arg0 g17 arg1 arg2 arg3 arg4 arg5 arg6 callkw20 : Val) (kw19 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_path_code k_2) →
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
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ e c, (getIterStack e c (a4) : RM (List Val)) (rt3) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (8 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item8) (rt10) = .ok false rt12) →
    (∀ ctx, om.isTrue ctx (arg0) (rt12) = .ok false rt14) →
    (∀ ctx, om.isTrue ctx (.bool true) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "compile_dir" r = .ok g17 { r with rt := rt18 }) →
    (kwNames (k_2) (rt18) = .ok kw19 (rt18)) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [item8, arg1, .none, arg2, arg3, arg4, arg5, arg6]) kw19 (rt18) = .ok callkw20 rt21) →
    (rt21.pendingExc = .null) →
    (7 < f.fast.size) →
    ((rt21).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (callkw20) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt12 rt14 rt16 rt17 : Rt) (k_2 g1 a4 it5 idx6 item8 idx9 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_compileall_py_compile_path_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ e c, (getIterStack e c (a4) : RM (List Val)) (rt3) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (8 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item8) (rt10) = .ok false rt12) →
    (∀ ctx, om.isTrue ctx (arg0) (rt12) = .ok false rt14) →
    (∀ ctx, om.isTrue ctx (.bool true) (rt14) = .ok false rt16) →
    (7 < f.fast.size) →
    ((rt16).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.bool true) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17t_Lib_compileall_py_compile_path_wp : w17t_Lib_compileall_py_compile_path_spec := by
  unfold w17t_Lib_compileall_py_compile_path_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_code : Code :=
{
  name := "add_exception"
  qualname := "_AllCompletedWaiter.add_exception"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["super", "add_exception", "stop_on_exception", "event", "set", "_decrement_pending_calls"]
  localsplusnames := #["self", "future", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt19 rt23 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a14 a18 m20 self21 call22 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "add_exception" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stop_on_exception" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "event" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "set" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt21 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a14 m18 self19 call20 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "add_exception" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stop_on_exception" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "_decrement_pending_calls" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_wp : w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_spec := by
  unfold w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_code : Code :=
{
  name := "_invoke_callbacks"
  qualname := "Future._invoke_callbacks"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "exception calling callback for %r"]
  names := #["_done_callbacks", "Exception", "LOGGER", "exception"]
  localsplusnames := #["self", "callback"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[147, 8, 33, 4, 161, 33, 65, 6, 7, 193, 5, 1, 65, 6, 7]
}

def w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_done_callbacks" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 a2 it3 idx4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_done_callbacks" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 : Rt) (arg0 a2 it3 idx4 item6 idx7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_done_callbacks" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (1 < f.fast.size) →
    (methodParts (item6) (rt8) = .ok none (rt8)) →
    (isFunction (item6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (item6) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ((rt10).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_wp : w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_spec := by
  unfold w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures__base_py_Future_cancel_code : Code :=
{
  name := "cancel"
  qualname := "Future.cancel"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Cancel the future if possible.\n\nReturns True if the future was cancelled, False otherwise. A future\ncannot be cancelled if it is running or has already completed.\n"]
  names := #["_condition", "_state", "RUNNING", "FINISHED", "CANCELLED", "CANCELLED_AND_NOTIFIED", "notify_all", "_invoke_callbacks"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 34 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 29, 66, 34, 5, 189, 28, 66, 34, 5, 193, 35, 37, 66, 34, 5, 194, 34, 11, 66, 50, 9]
}

def w17t_Lib_concurrent_futures__base_py_Future_cancel_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt20 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "RUNNING" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "FINISHED" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.contains ctx (.ref (rt16).heap.size) (a12) ({ rt16 with heap := (rt16).heap.push (.tuple ([g13, g15] : List Val).toArray) }) = .ok true rt18) →
    (methodParts (sm3) (rt18) = .ok none (rt18)) →
    (isFunction (sm3) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.bool false) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 a20 g21 g23 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "RUNNING" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "FINISHED" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.contains ctx (.ref (rt16).heap.size) (a12) ({ rt16 with heap := (rt16).heap.push (.tuple ([g13, g15] : List Val).toArray) }) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt18) = .ok a20 rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "CANCELLED" r = .ok g21 { r with rt := rt22 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "CANCELLED_AND_NOTIFIED" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.contains ctx (.ref (rt24).heap.size) (a20) ({ rt24 with heap := (rt24).heap.push (.tuple ([g21, g23] : List Val).toArray) }) = .ok true rt26) →
    (methodParts (sm3) (rt26) = .ok none (rt26)) →
    (isFunction (sm3) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.bool true) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt29 rt30 rt32 rt36 rt38 rt39 rt43 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 a20 g21 g23 g27 a31 m33 self34 call35 call37 m40 self41 call42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "RUNNING" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "FINISHED" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.contains ctx (.ref (rt16).heap.size) (a12) ({ rt16 with heap := (rt16).heap.push (.tuple ([g13, g15] : List Val).toArray) }) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt18) = .ok a20 rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "CANCELLED" r = .ok g21 { r with rt := rt22 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "CANCELLED_AND_NOTIFIED" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.contains ctx (.ref (rt24).heap.size) (a20) ({ rt24 with heap := (rt24).heap.push (.tuple ([g21, g23] : List Val).toArray) }) = .ok false rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "CANCELLED" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (g27) (rt28) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "notify_all" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (methodParts (sm3) (rt36) = .ok none (rt36)) →
    (isFunction (sm3) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_invoke_callbacks" (rt38) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.bool true) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures__base_py_Future_cancel_wp : w17t_Lib_concurrent_futures__base_py_Future_cancel_spec := by
  unfold w17t_Lib_concurrent_futures__base_py_Future_cancel_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_code : Code :=
{
  name := "add_done_callback"
  qualname := "Future.add_done_callback"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Attaches a callable that will be called when the future finishes.\n\nArgs:\n    fn: A callable that will be called with this future as its only\n        argument when the future completes or is cancelled.  The\n        callable will always be called by a thread in the same\n        process in which it was added.  If the future has already\n        completed or been cancelled then the callable will be\n        called immediately.  These callables are called in the\n        order that they were added.\n", .str "exception calling callback for %r"]
  names := #["_condition", "_state", "CANCELLED", "CANCELLED_AND_NOTIFIED", "FINISHED", "_done_callbacks", "append", "Exception", "LOGGER", "exception"]
  localsplusnames := #["self", "fn"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 27 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 61, 65, 49, 5, 193, 39, 8, 66, 4, 0, 193, 49, 11, 66, 1, 9, 194, 4, 33, 66, 41, 3, 194, 40, 1, 66, 41, 3]
}

def w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 g17 call21 arg1 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "CANCELLED" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "CANCELLED_AND_NOTIFIED" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "FINISHED" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.contains ctx (.ref (rt18).heap.size) (a12) ({ rt18 with heap := (rt18).heap.push (.tuple ([g13, g15, g17] : List Val).toArray) }) = .ok true rt20) →
    (methodParts (sm3) (rt20) = .ok none (rt20)) →
    (isFunction (sm3) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (methodParts (arg1) (rt22) = .ok none (rt22)) →
    (isFunction (arg1) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [arg0]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt21 rt23 rt27 rt29 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 g17 a22 m24 self25 arg1 call26 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_condition" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "CANCELLED" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "CANCELLED_AND_NOTIFIED" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "FINISHED" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.contains ctx (.ref (rt18).heap.size) (a12) ({ rt18 with heap := (rt18).heap.push (.tuple ([g13, g15, g17] : List Val).toArray) }) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_done_callbacks" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "append" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [arg1]) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (sm3) (rt27) = .ok none (rt27)) →
    (isFunction (sm3) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_wp : w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_spec := by
  unfold w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code : Code :=
{
  name := "finalize"
  qualname := "WorkerContext.finalize"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["interp", "results", "close"]
  localsplusnames := #["self", "interp", "results"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .DELETE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "interp" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "interp" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "results" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "results" (.none) (rt3) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "interp" (.none) (rt5) = .ok () rt6) →
    (a4 = .none) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 rt7 rt11 : Rt) (arg0 a2 a4 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "interp" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "results" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "results" (.none) (rt3) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "interp" (.none) (rt5) = .ok () rt6) →
    (a4 = .none) →
    (a2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a2) "close" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "interp" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "results" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "results" (.none) (rt3) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "interp" (.none) (rt5) = .ok () rt6) →
    (a4 ≠ .none) →
    ((a4 == .null) = false) →
    (2 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 rt7 rt11 : Rt) (arg0 a2 a4 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "interp" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "results" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "results" (.none) (rt3) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "interp" (.none) (rt5) = .ok () rt6) →
    (a4 ≠ .none) →
    ((a4 == .null) = false) →
    (2 < f.fast.size) →
    (a2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a2) "close" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_wp : w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_spec := by
  unfold w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___code : Code :=
{
  name := "__init__"
  qualname := "InterpreterPoolExecutor.__init__"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 1
  stacksize := 6
  consts := #[.str "Initializes a new InterpreterPoolExecutor instance.\n\nArgs:\n    max_workers: The maximum number of interpreters that can be used\n        to execute the given calls.\n    thread_name_prefix: An optional name prefix to give our threads.\n    initializer: A callable or script used to initialize\n        each worker interpreter.\n    initargs: A tuple of arguments to pass to the initializer.\n", .str "InterpreterPoolExecutor-"]
  names := #["_counter", "super", "__init__"]
  localsplusnames := #["self", "max_workers", "thread_name_prefix", "initializer", "initargs", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (cf2 arg2 g5 dv7 arg0 sup9 sa11 arg1 arg3 arg4 call13 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___code) →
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
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt4) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "super" r = .ok g5 { r with rt := rt6 }) →
    (cellGet (cf2) (rt6) = .ok dv7 rt8) →
    (dv7 ≠ .null) →
    (∀ ctx, om.call ctx (g5) (if (9 &&& 2 != 0) || (g5 == .cls "super") then [dv7, arg0] else []) [] (rt8) = .ok sup9 rt10) →
    (∀ ctx, om.getAttr ctx (sup9) "__init__" (rt10) = .ok sa11 rt12) →
    (methodParts (sa11) (rt12) = .ok none (rt12)) →
    (isFunction (sa11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sa11) (withSelf (.null) [arg1, arg2, arg3, arg4]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt21 : Rt) (cf2 arg2 arg0 m6 self7 call8 fmt10 g12 dv14 sup16 sa18 arg1 arg3 arg4 call20 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___code) →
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
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "_counter" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ sv, (call8) ≠ .str sv) →
    (∀ ctx, om.format ctx (call8) .null (rt9) = .ok fmt10 rt11) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "super" r = .ok g12 { r with rt := rt13 }) →
    (cellGet (cf2) (rt13) = .ok dv14 rt15) →
    (dv14 ≠ .null) →
    (∀ ctx, om.call ctx (g12) (if (9 &&& 2 != 0) || (g12 == .cls "super") then [dv14, arg0] else []) [] (rt15) = .ok sup16 rt17) →
    (∀ ctx, om.getAttr ctx (sup16) "__init__" (rt17) = .ok sa18 rt19) →
    (methodParts (sa18) (rt19) = .ok none (rt19)) →
    (isFunction (sa18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (sa18) (withSelf (.null) [arg1, .str (String.join (([Val.str "InterpreterPoolExecutor-", fmt10] : List Val).map fun | Val.str sv => sv | _ => "")), arg3, arg4]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___wp : w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___spec := by
  unfold w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___code (k_1 : Val) : Code :=
{
  name := "__init__"
  qualname := "_ThreadWakeup.__init__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool false, k_1]
  names := #["_closed", "threading", "Lock", "_lock", "mp", "Pipe", "_reader", "_writer"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_closed" (.bool false) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt7 rt8 rt10 rt11 rt15 rt18 rt19 rt20 : Rt) (k_1 arg0 g2 a5 call6 g9 a12 callkw14 u16 u17 : Val) (kw13 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_closed" (.bool false) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "threading" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "Lock" (rt3) = .ok a5 rt4) →
    (methodParts (a5) (rt4) = .ok none (rt4)) →
    (isFunction (a5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (a5) (withSelf (.null) []) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call6) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "mp" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "Pipe" (rt10) = .ok a12 rt11) →
    (kwNames (k_1) (rt11) = .ok kw13 (rt11)) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [.bool false]) kw13 (rt11) = .ok callkw14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (callkw14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "_reader" (u16) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_writer" (u17) (rt19) = .ok () rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___wp : w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___spec := by
  unfold w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_code : Code :=
{
  name := "_on_queue_feeder_error"
  qualname := "_SafeQueue._on_queue_feeder_error"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 1
  stacksize := 7
  consts := #[.str "\n\"\"\"\n{}\"\"\""]
  names := #["isinstance", "_CallItem", "format_exception", "type", "__traceback__", "_RemoteTraceback", "format", "join", "__cause__", "pending_work_items", "pop", "work_id", "thread_wakeup", "wakeup", "future", "set_exception", "super", "_on_queue_feeder_error"]
  localsplusnames := #["self", "e", "obj", "tb", "work_item", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 177 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 69 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (cf2 g3 arg2 g5 call7 g11 dv13 arg0 sup15 sa17 arg1 call19 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_code) →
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
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CallItem" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "super" r = .ok g11 { r with rt := rt12 }) →
    (cellGet (cf2) (rt12) = .ok dv13 rt14) →
    (dv13 ≠ .null) →
    (∀ ctx, om.call ctx (g11) (if (69 &&& 2 != 0) || (g11 == .cls "super") then [dv13, arg0] else []) [] (rt14) = .ok sup15 rt16) →
    (∀ ctx, om.getAttr ctx (sup15) "_on_queue_feeder_error" (rt16) = .ok sa17 rt18) →
    (methodParts (sa17) (rt18) = .ok none (rt18)) →
    (isFunction (sa17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (sa17) (withSelf (.null) [arg1, arg2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt22 rt23 rt26 rt30 rt32 rt34 rt35 rt36 rt38 rt41 rt44 rt45 rt47 rt51 : Rt) (cf2 g3 arg2 g5 call7 g11 g13 arg1 call15 a18 call19 g21 m24 self25 m27 self28 call29 call31 call33 arg0 a37 m39 self40 a42 call43 a46 m48 self49 call50 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_code) →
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
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CallItem" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "format_exception" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "type" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg1) "__traceback__" (rt16) = .ok a18 rt17) →
    (methodParts (g11) (rt17) = .ok none (rt17)) →
    (isFunction (g11) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call15, arg1, a18]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_RemoteTraceback" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getMethod ctx (.str "\n\"\"\"\n{}\"\"\"") "format" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call19]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (g21) (rt32) = .ok none (rt32)) →
    (isFunction (g21) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg1) "__cause__" (call33) (rt34) = .ok () rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "pending_work_items" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "pop" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg2) "work_id" (rt38) = .ok a42 rt41) →
    (methodParts (m39) (rt41) = .ok none (rt41)) →
    (isFunction (m39) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [a42, .none]) [] (rt41) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.getMethod ctx (a46) "wakeup" (rt45) = .ok (m48, self49) rt47) →
    (methodParts (m48) (rt47) = .ok none (rt47)) →
    (isFunction (m48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) []) [] (rt47) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (call43 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt22 rt23 rt26 rt30 rt32 rt34 rt35 rt36 rt38 rt41 rt44 rt45 rt47 rt51 rt52 rt54 rt58 : Rt) (cf2 g3 arg2 g5 call7 g11 g13 arg1 call15 a18 call19 g21 m24 self25 m27 self28 call29 call31 call33 arg0 a37 m39 self40 a42 call43 a46 m48 self49 call50 a53 m55 self56 call57 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_code) →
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
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CallItem" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "format_exception" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "type" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg1) "__traceback__" (rt16) = .ok a18 rt17) →
    (methodParts (g11) (rt17) = .ok none (rt17)) →
    (isFunction (g11) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call15, arg1, a18]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_RemoteTraceback" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getMethod ctx (.str "\n\"\"\"\n{}\"\"\"") "format" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call19]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (g21) (rt32) = .ok none (rt32)) →
    (isFunction (g21) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg1) "__cause__" (call33) (rt34) = .ok () rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "pending_work_items" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "pop" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg2) "work_id" (rt38) = .ok a42 rt41) →
    (methodParts (m39) (rt41) = .ok none (rt41)) →
    (isFunction (m39) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [a42, .none]) [] (rt41) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.getMethod ctx (a46) "wakeup" (rt45) = .ok (m48, self49) rt47) →
    (methodParts (m48) (rt47) = .ok none (rt47)) →
    (isFunction (m48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) []) [] (rt47) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (call43 ≠ .none) →
    (∀ ctx, om.getAttr ctx (call43) "future" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.getMethod ctx (a53) "set_exception" (rt52) = .ok (m55, self56) rt54) →
    (methodParts (m55) (rt54) = .ok none (rt54)) →
    (isFunction (m55) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m55) (withSelf (self56) [arg1]) [] (rt54) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_wp : w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_spec := by
  unfold w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code : Code :=
{
  name := "_join_executor_internals"
  qualname := "_ExecutorManagerThread._join_executor_internals"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["shutdown_workers", "call_queue", "close", "join_thread", "thread_wakeup", "processes", "values", "terminate", "join"]
  localsplusnames := #["self", "broken", "p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt12 rt16 rt17 rt19 rt23 rt24 rt26 rt30 rt33 rt34 : Rt) (arg1 arg0 a4 m6 self7 call8 a11 m13 self14 call15 a18 m20 self21 call22 a25 m27 self28 call29 it31 idx32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "close" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "join_thread" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "close" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processes" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "values" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call29) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok none rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt24 rt28 rt29 rt31 rt35 rt38 rt39 : Rt) (arg1 arg0 m4 self5 call6 a9 m11 self12 call13 a16 m18 self19 call20 a23 m25 self26 call27 a30 m32 self33 call34 it36 idx37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown_workers" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "close" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "join_thread" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "close" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processes" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "values" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) []) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call34) : RM (List Val)) (rt35) = .ok [it36, idx37] rt38) →
    (∀ e, (virtualNext e (it36) (idx37) : RM (Option (Val × Val))) (rt38) = .ok none rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt12 rt16 rt17 rt19 rt23 rt24 rt26 rt30 rt33 rt36 rt38 rt39 rt43 rt44 rt48 rt49 : Rt) (arg1 arg0 a4 m6 self7 call8 a11 m13 self14 call15 a18 m20 self21 call22 a25 m27 self28 call29 it31 idx32 item34 idx35 m40 self41 call42 m45 self46 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "close" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "join_thread" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "close" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processes" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "values" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call29) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok (some (item34, idx35)) rt36) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt36) = .ok true rt38) →
    (∀ ctx, om.getMethod ctx (item34) "terminate" (rt38) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (item34) "join" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ((rt48).pendingExc = .null) →
    (∀ e, (virtualNext e (it31) (idx35) : RM (Option (Val × Val))) (rt48) = .ok none rt49) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt12 rt16 rt17 rt19 rt23 rt24 rt26 rt30 rt33 rt36 rt38 rt39 rt43 rt44 : Rt) (arg1 arg0 a4 m6 self7 call8 a11 m13 self14 call15 a18 m20 self21 call22 a25 m27 self28 call29 it31 idx32 item34 idx35 m40 self41 call42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "close" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "join_thread" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "close" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processes" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "values" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call29) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok (some (item34, idx35)) rt36) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt36) = .ok false rt38) →
    (∀ ctx, om.getMethod ctx (item34) "join" (rt38) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ((rt43).pendingExc = .null) →
    (∀ e, (virtualNext e (it31) (idx35) : RM (Option (Val × Val))) (rt43) = .ok none rt44) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt24 rt28 rt29 rt31 rt35 rt38 rt41 rt43 rt44 rt48 rt49 rt53 rt54 : Rt) (arg1 arg0 m4 self5 call6 a9 m11 self12 call13 a16 m18 self19 call20 a23 m25 self26 call27 a30 m32 self33 call34 it36 idx37 item39 idx40 m45 self46 call47 m50 self51 call52 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown_workers" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "close" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "join_thread" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "close" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processes" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "values" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) []) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call34) : RM (List Val)) (rt35) = .ok [it36, idx37] rt38) →
    (∀ e, (virtualNext e (it36) (idx37) : RM (Option (Val × Val))) (rt38) = .ok (some (item39, idx40)) rt41) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt41) = .ok true rt43) →
    (∀ ctx, om.getMethod ctx (item39) "terminate" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (item39) "join" (rt48) = .ok (m50, self51) rt49) →
    (methodParts (m50) (rt49) = .ok none (rt49)) →
    (isFunction (m50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) []) [] (rt49) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    ((rt53).pendingExc = .null) →
    (∀ e, (virtualNext e (it36) (idx40) : RM (Option (Val × Val))) (rt53) = .ok none rt54) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt24 rt28 rt29 rt31 rt35 rt38 rt41 rt43 rt44 rt48 rt49 : Rt) (arg1 arg0 m4 self5 call6 a9 m11 self12 call13 a16 m18 self19 call20 a23 m25 self26 call27 a30 m32 self33 call34 it36 idx37 item39 idx40 m45 self46 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown_workers" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "close" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "call_queue" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "join_thread" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_wakeup" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "close" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processes" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "values" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) []) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call34) : RM (List Val)) (rt35) = .ok [it36, idx37] rt38) →
    (∀ e, (virtualNext e (it36) (idx37) : RM (Option (Val × Val))) (rt38) = .ok (some (item39, idx40)) rt41) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt41) = .ok false rt43) →
    (∀ ctx, om.getMethod ctx (item39) "join" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ((rt48).pendingExc = .null) →
    (∀ e, (virtualNext e (it36) (idx40) : RM (Option (Val × Val))) (rt48) = .ok none rt49) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_wp : w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_spec := by
  unfold w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_code (k_1 : Val) : Code :=
{
  name := "_adjust_process_count"
  qualname := "ProcessPoolExecutor._adjust_process_count"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, k_1, .str "https://github.com/python/cpython/issues/90622"]
  names := #["_processes", "_force_shutting_down", "_idle_worker_semaphore", "acquire", "len", "_max_workers", "_safe_to_dynamically_spawn_children", "_executor_manager_thread", "_spawn_process"]
  localsplusnames := #["self", "process_count"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (k_1 arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_force_shutting_down" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt14 rt16 : Rt) (k_1 arg0 a2 a4 a8 m10 self11 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_force_shutting_down" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_idle_worker_semaphore" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "acquire" (rt7) = .ok (m10, self11) rt9) →
    (kwNames (k_1) (rt9) = .ok kw12 (rt9)) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.bool false]) kw12 (rt9) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (callkw13) (rt14) = .ok true rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_wp : w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_spec := by
  unfold w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code : Code :=
{
  name := "shutdown"
  qualname := "ProcessPoolExecutor.shutdown"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.bool true]
  names := #["_shutdown_lock", "_cancel_pending_futures", "_shutdown_thread", "_executor_manager_thread_wakeup", "wakeup", "_executor_manager_thread", "join", "_call_queue", "_result_queue", "close", "_processes"]
  localsplusnames := #["self", "wait", "cancel_futures"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 149 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 54, 67, 25, 5, 195, 25, 11, 67, 41, 9]
}

def w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt19 rt20 rt21 rt23 rt24 rt25 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 a22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt17) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt19) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt20) = .ok a22 rt21) →
    (a22 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt21) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt24) = .ok () rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt26 rt27 rt28 rt30 rt31 rt32 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 a29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt24) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt27) = .ok a29 rt28) →
    (a29 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt28) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt31) = .ok () rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt19 rt20 rt21 rt24 rt25 rt27 rt31 rt32 rt33 rt34 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 a22 arg1 a26 m28 self29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt17) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt19) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt20) = .ok a22 rt21) →
    (a22 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "close" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt33) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt19 rt20 rt21 rt24 rt25 rt26 rt27 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 a22 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt17) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt19) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt20) = .ok a22 rt21) →
    (a22 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt21) = .ok false rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt26) = .ok () rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt20 rt21 rt23 rt27 rt28 rt29 rt30 rt32 rt33 rt34 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 arg1 a22 m24 self25 call26 a31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "join" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt28) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt29) = .ok a31 rt30) →
    (a31 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt30) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt33) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt20 rt21 rt22 rt23 rt25 rt26 rt27 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 arg1 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok false rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt21) = .ok () rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt22) = .ok a24 rt23) →
    (a24 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt23) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt26) = .ok () rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt26 rt27 rt28 rt31 rt32 rt34 rt38 rt39 rt40 rt41 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 a29 arg1 a33 m35 self36 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt24) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt27) = .ok a29 rt28) →
    (a29 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt28) = .ok true rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.getMethod ctx (a33) "close" (rt32) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) []) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt38) = .ok () rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt39) = .ok () rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt40) = .ok () rt41) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt26 rt27 rt28 rt31 rt32 rt33 rt34 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 a29 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt24) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt27) = .ok a29 rt28) →
    (a29 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt28) = .ok false rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt33) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt27 rt28 rt30 rt34 rt35 rt36 rt37 rt39 rt40 rt41 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 arg1 a29 m31 self32 call33 a38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt24) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "join" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) []) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt34) = .ok () rt35) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt35) = .ok () rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt36) = .ok a38 rt37) →
    (a38 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt37) = .ok () rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt39) = .ok () rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt40) = .ok () rt41) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt27 rt28 rt29 rt30 rt32 rt33 rt34 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 arg1 a31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt24) = .ok false rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt28) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt29) = .ok a31 rt30) →
    (a31 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt30) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt33) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt20 rt21 rt23 rt27 rt28 rt29 rt30 rt33 rt34 rt36 rt40 rt41 rt42 rt43 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 arg1 a22 m24 self25 call26 a31 a35 m37 self38 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "join" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt28) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt29) = .ok a31 rt30) →
    (a31 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt30) = .ok true rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.getMethod ctx (a35) "close" (rt34) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) []) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt40) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt41) = .ok () rt42) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt42) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt20 rt21 rt23 rt27 rt28 rt29 rt30 rt33 rt34 rt35 rt36 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 arg1 a22 m24 self25 call26 a31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (methodParts (sm3) (rt13) = .ok none (rt13)) →
    (isFunction (sm3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt16) = .ok a18 rt17) →
    (a18 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "join" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt28) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt29) = .ok a31 rt30) →
    (a31 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt30) = .ok false rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt33) = .ok () rt34) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt34) = .ok () rt35) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt35) = .ok () rt36) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt27 rt28 rt30 rt34 rt35 rt36 rt37 rt40 rt41 rt43 rt47 rt48 rt49 rt50 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 arg1 a29 m31 self32 call33 a38 a42 m44 self45 call46 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt24) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "join" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) []) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt34) = .ok () rt35) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt35) = .ok () rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt36) = .ok a38 rt37) →
    (a38 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt37) = .ok true rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt40) = .ok a42 rt41) →
    (∀ ctx, om.getMethod ctx (a42) "close" (rt41) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) []) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt47) = .ok () rt48) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt49) = .ok () rt50) →
    ∀ fuel : Nat, evalFrame P om (fuel + 73) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt15 rt17 rt21 rt23 rt24 rt27 rt28 rt30 rt34 rt35 rt36 rt37 rt40 rt41 rt42 rt43 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 a16 m18 self19 call20 call22 a25 arg1 a29 m31 self32 call33 a38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancel_pending_futures" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_shutdown_thread" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread_wakeup" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wakeup" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt23) = .ok a25 rt24) →
    (a25 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt24) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_executor_manager_thread" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "join" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) []) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread" (.none) (rt34) = .ok () rt35) →
    (∀ ctx, om.setAttr ctx (arg0) "_call_queue" (.none) (rt35) = .ok () rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_result_queue" (rt36) = .ok a38 rt37) →
    (a38 ≠ .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt37) = .ok false rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "_result_queue" (.none) (rt40) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_processes" (.none) (rt41) = .ok () rt42) →
    (∀ ctx, om.setAttr ctx (arg0) "_executor_manager_thread_wakeup" (.none) (rt42) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_wp : w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_spec := by
  unfold w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_spec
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


def w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code (k_2 : Val) : Code :=
{
  name := "_force_shutdown"
  qualname := "ProcessPoolExecutor._force_shutdown"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Attempts to terminate or kill the executor's workers based off the\ngiven operation. Iterates through all of the current processes and\nperforms the relevant task if the process is still alive.\n\nAfter terminating workers, the pool will be in a broken state\nand no longer usable (for instance, new tasks should not be\nsubmitted).\n", .str "Unsupported operation: ", k_2]
  names := #["_SHUTDOWN_CALLBACK_OPERATION", "ValueError", "_shutdown_lock", "_force_shutting_down", "_processes", "copy", "shutdown", "values", "is_alive", "_TERMINATE", "terminate", "_KILL", "kill", "ProcessLookupError"]
  localsplusnames := #["self", "operation", "processes", "proc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 90 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 202 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 127 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 145 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[176, 8, 67, 58, 5, 194, 32, 22, 68, 13, 4, 194, 58, 27, 68, 31, 4, 195, 23, 27, 68, 31, 4, 195, 58, 11, 68, 10, 9, 196, 13, 11, 68, 28, 7, 196, 27, 1, 68, 28, 7, 196, 31, 11, 68, 46, 7, 196, 45, 1, 68, 46, 7]
}

def w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (k_2 arg1 g1 g5 call9 ev11 : Val) (cv7 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "ValueError" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.repr ctx (arg1) (rt6) = .ok (.str cv7) rt8) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str (String.join (([Val.str "Unsupported operation: ", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 27 } (ev11) (rt12))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt27 rt31 rt32 rt37 rt39 rt40 rt44 rt47 rt48 : Rt) (k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 a26 m28 self29 call30 m33 self34 callkw36 m41 self42 call43 it45 idx46 : Val) (kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_force_shutting_down" (.bool true) (rt14) = .ok () rt15) →
    (methodParts (sm7) (rt15) = .ok none (rt15)) →
    (isFunction (sm7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "copy" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown" (rt31) = .ok (m33, self34) rt32) →
    (kwNames (k_2) (rt32) = .ok kw35 (rt32)) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [.bool false, .bool true]) kw35 (rt32) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt37) = .ok true rt39) →
    (∀ ctx, om.getMethod ctx (call30) "values" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call43) : RM (List Val)) (rt44) = .ok [it45, idx46] rt47) →
    (∀ e, (virtualNext e (it45) (idx46) : RM (Option (Val × Val))) (rt47) = .ok none rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt27 rt31 rt32 rt37 rt39 : Rt) (k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 a26 m28 self29 call30 m33 self34 callkw36 : Val) (kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_force_shutting_down" (.bool true) (rt14) = .ok () rt15) →
    (methodParts (sm7) (rt15) = .ok none (rt15)) →
    (isFunction (sm7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "copy" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown" (rt31) = .ok (m33, self34) rt32) →
    (kwNames (k_2) (rt32) = .ok kw35 (rt32)) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [.bool false, .bool true]) kw35 (rt32) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt37) = .ok false rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt30 rt32 rt33 rt37 rt40 rt41 : Rt) (k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 m26 self27 callkw29 m34 self35 call36 it38 idx39 : Val) (kw28 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_force_shutting_down" (.bool true) (rt14) = .ok () rt15) →
    (methodParts (sm7) (rt15) = .ok none (rt15)) →
    (isFunction (sm7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown" (rt24) = .ok (m26, self27) rt25) →
    (kwNames (k_2) (rt25) = .ok kw28 (rt25)) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.bool false, .bool true]) kw28 (rt25) = .ok callkw29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (mp18) (rt30) = .ok true rt32) →
    (∀ ctx, om.getMethod ctx (mp18) "values" (rt32) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call36) : RM (List Val)) (rt37) = .ok [it38, idx39] rt40) →
    (∀ e, (virtualNext e (it38) (idx39) : RM (Option (Val × Val))) (rt40) = .ok none rt41) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt30 rt32 : Rt) (k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 m26 self27 callkw29 : Val) (kw28 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_force_shutting_down" (.bool true) (rt14) = .ok () rt15) →
    (methodParts (sm7) (rt15) = .ok none (rt15)) →
    (isFunction (sm7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown" (rt24) = .ok (m26, self27) rt25) →
    (kwNames (k_2) (rt25) = .ok kw28 (rt25)) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.bool false, .bool true]) kw28 (rt25) = .ok callkw29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (mp18) (rt30) = .ok false rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt27 rt31 rt32 rt37 rt39 rt40 rt44 rt47 rt50 rt51 rt55 rt57 rt58 : Rt) (k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 a26 m28 self29 call30 m33 self34 callkw36 m41 self42 call43 it45 idx46 item48 idx49 m52 self53 call54 : Val) (kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_force_shutting_down" (.bool true) (rt14) = .ok () rt15) →
    (methodParts (sm7) (rt15) = .ok none (rt15)) →
    (isFunction (sm7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "copy" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown" (rt31) = .ok (m33, self34) rt32) →
    (kwNames (k_2) (rt32) = .ok kw35 (rt32)) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [.bool false, .bool true]) kw35 (rt32) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt37) = .ok true rt39) →
    (∀ ctx, om.getMethod ctx (call30) "values" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call43) : RM (List Val)) (rt44) = .ok [it45, idx46] rt47) →
    (∀ e, (virtualNext e (it45) (idx46) : RM (Option (Val × Val))) (rt47) = .ok (some (item48, idx49)) rt50) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item48) "is_alive" (rt50) = .ok (m52, self53) rt51) →
    (methodParts (m52) (rt51) = .ok none (rt51)) →
    (isFunction (m52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) []) [] (rt51) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call54) (rt55) = .ok false rt57) →
    ((rt57).pendingExc = .null) →
    (∀ e, (virtualNext e (it45) (idx49) : RM (Option (Val × Val))) (rt57) = .ok none rt58) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt30 rt32 rt33 rt37 rt40 rt43 rt44 rt48 rt50 rt51 : Rt) (k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 m26 self27 callkw29 m34 self35 call36 it38 idx39 item41 idx42 m45 self46 call47 : Val) (kw28 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SHUTDOWN_CALLBACK_OPERATION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_shutdown_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_force_shutting_down" (.bool true) (rt14) = .ok () rt15) →
    (methodParts (sm7) (rt15) = .ok none (rt15)) →
    (isFunction (sm7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_processes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getMethod ctx (arg0) "shutdown" (rt24) = .ok (m26, self27) rt25) →
    (kwNames (k_2) (rt25) = .ok kw28 (rt25)) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.bool false, .bool true]) kw28 (rt25) = .ok callkw29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (mp18) (rt30) = .ok true rt32) →
    (∀ ctx, om.getMethod ctx (mp18) "values" (rt32) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call36) : RM (List Val)) (rt37) = .ok [it38, idx39] rt40) →
    (∀ e, (virtualNext e (it38) (idx39) : RM (Option (Val × Val))) (rt40) = .ok (some (item41, idx42)) rt43) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item41) "is_alive" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call47) (rt48) = .ok false rt50) →
    ((rt50).pendingExc = .null) →
    (∀ e, (virtualNext e (it38) (idx42) : RM (Option (Val × Val))) (rt50) = .ok none rt51) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_wp : w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_spec := by
  unfold w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_code (k_1 : Val) (k_2 : Val) (k_4 : Val) : Code :=
{
  name := "_adjust_thread_count"
  qualname := "ThreadPoolExecutor._adjust_thread_count"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.int (0), k_1, k_2, .str "%s_%d", k_4]
  names := #["_idle_semaphore", "acquire", "_work_queue", "len", "_threads", "_max_workers", "_thread_name_prefix", "threading", "Thread", "_worker", "weakref", "ref", "_create_worker_context", "start", "add", "_threads_queues"]
  localsplusnames := #["self", "weakref_cb", "num_threads", "thread_name", "t"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 172 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_4 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_code k_1 k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_idle_semaphore" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt8 rt10 : Rt) (k_1 k_2 k_4 arg0 a2 m4 self5 callkw7 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_code k_1 k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_idle_semaphore" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "acquire" (rt1) = .ok (m4, self5) rt3) →
    (kwNames (k_1) (rt3) = .ok kw6 (rt3)) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [Val.int 0]) kw6 (rt3) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (callkw7) (rt8) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_wp : w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_spec := by
  unfold w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17t-Lib-bdb-py-Breakpoint---init--"
    pyFile := "Lib/bdb.py"
    pyFns := ["Breakpoint.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 3 paths, sha256=584098b8200e350a)."
    source := "Lib/bdb.py:Breakpoint.__init__"
    status := .proven
    prop := ``w17t_Lib_bdb_py_Breakpoint___init___spec
    thm := some ``w17t_Lib_bdb_py_Breakpoint___init___wp },
  { id := "bytecode-wp-w17t-Lib-bdb-py-Breakpoint-clearBreakpoints"
    pyFile := "Lib/bdb.py"
    pyFns := ["Breakpoint.clearBreakpoints"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=79cf8031f41ce0df)."
    source := "Lib/bdb.py:Breakpoint.clearBreakpoints"
    status := .proven
    prop := ``w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_spec
    thm := some ``w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_wp },
  { id := "bytecode-wp-w17t-Lib-bdb-py-Breakpoint-deleteMe"
    pyFile := "Lib/bdb.py"
    pyFns := ["Breakpoint.deleteMe"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=f496adadfd78d4e0)."
    source := "Lib/bdb.py:Breakpoint.deleteMe"
    status := .proven
    prop := ``w17t_Lib_bdb_py_Breakpoint_deleteMe_spec
    thm := some ``w17t_Lib_bdb_py_Breakpoint_deleteMe_wp },
  { id := "bytecode-wp-w17t-Lib-bdb-py-Breakpoint-enable"
    pyFile := "Lib/bdb.py"
    pyFns := ["Breakpoint.enable"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=de78cb2ca3600f32)."
    source := "Lib/bdb.py:Breakpoint.enable"
    status := .proven
    prop := ``w17t_Lib_bdb_py_Breakpoint_enable_spec
    thm := some ``w17t_Lib_bdb_py_Breakpoint_enable_wp },
  { id := "bytecode-wp-w17t-Lib-bdb-py-Breakpoint-disable"
    pyFile := "Lib/bdb.py"
    pyFns := ["Breakpoint.disable"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c04622e81f2e0623)."
    source := "Lib/bdb.py:Breakpoint.disable"
    status := .proven
    prop := ``w17t_Lib_bdb_py_Breakpoint_disable_spec
    thm := some ``w17t_Lib_bdb_py_Breakpoint_disable_wp },
  { id := "bytecode-wp-w17t-Lib-bdb-py-Breakpoint-bpprint"
    pyFile := "Lib/bdb.py"
    pyFns := ["Breakpoint.bpprint"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=4d7323840e9d2bc0)."
    source := "Lib/bdb.py:Breakpoint.bpprint"
    status := .proven
    prop := ``w17t_Lib_bdb_py_Breakpoint_bpprint_spec
    thm := some ``w17t_Lib_bdb_py_Breakpoint_bpprint_wp },
  { id := "bytecode-wp-w17t-Lib-bdb-py-effective"
    pyFile := "Lib/bdb.py"
    pyFns := ["effective"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 5 paths, sha256=a6d16b2d4ef08ee8)."
    source := "Lib/bdb.py:effective"
    status := .proven
    prop := ``w17t_Lib_bdb_py_effective_spec
    thm := some ``w17t_Lib_bdb_py_effective_wp },
  { id := "bytecode-wp-w17t-Lib-cmd-py-Cmd---init--"
    pyFile := "Lib/cmd.py"
    pyFns := ["Cmd.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 6 paths, sha256=87e4bcd58cdb5027)."
    source := "Lib/cmd.py:Cmd.__init__"
    status := .proven
    prop := ``w17t_Lib_cmd_py_Cmd___init___spec
    thm := some ``w17t_Lib_cmd_py_Cmd___init___wp },
  { id := "bytecode-wp-w17t-Lib-cmd-py-Cmd-parseline"
    pyFile := "Lib/cmd.py"
    pyFns := ["Cmd.parseline"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 2 paths, sha256=583c5492262fd6b9)."
    source := "Lib/cmd.py:Cmd.parseline"
    status := .proven
    prop := ``w17t_Lib_cmd_py_Cmd_parseline_spec
    thm := some ``w17t_Lib_cmd_py_Cmd_parseline_wp },
  { id := "bytecode-wp-w17t-Lib-code-py-InteractiveInterpreter---init--"
    pyFile := "Lib/code.py"
    pyFns := ["InteractiveInterpreter.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 4 paths, sha256=83e0a704d4555bab)."
    source := "Lib/code.py:InteractiveInterpreter.__init__"
    status := .proven
    prop := ``w17t_Lib_code_py_InteractiveInterpreter___init___spec
    thm := some ``w17t_Lib_code_py_InteractiveInterpreter___init___wp },
  { id := "bytecode-wp-w17t-Lib-code-py-InteractiveInterpreter-runsource"
    pyFile := "Lib/code.py"
    pyFns := ["InteractiveInterpreter.runsource"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 4 paths, sha256=cb9b7bcf73da97ff)."
    source := "Lib/code.py:InteractiveInterpreter.runsource"
    status := .proven
    prop := ``w17t_Lib_code_py_InteractiveInterpreter_runsource_spec
    thm := some ``w17t_Lib_code_py_InteractiveInterpreter_runsource_wp },
  { id := "bytecode-wp-w17t-Lib-code-py-InteractiveConsole-interact"
    pyFile := "Lib/code.py"
    pyFns := ["InteractiveConsole.interact"]
    statement := "Certified bytecode WP with E37 blind external spec (9/16 non-trivial mutants killed, 1 paths, sha256=c3818715e8633ddd)."
    source := "Lib/code.py:InteractiveConsole.interact"
    status := .proven
    prop := ``w17t_Lib_code_py_InteractiveConsole_interact_spec
    thm := some ``w17t_Lib_code_py_InteractiveConsole_interact_wp },
  { id := "bytecode-wp-w17t-Lib-code-py-InteractiveConsole-push"
    pyFile := "Lib/code.py"
    pyFns := ["InteractiveConsole.push"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 5 paths, sha256=b39daf1d4369eb62)."
    source := "Lib/code.py:InteractiveConsole.push"
    status := .proven
    prop := ``w17t_Lib_code_py_InteractiveConsole_push_spec
    thm := some ``w17t_Lib_code_py_InteractiveConsole_push_wp },
  { id := "bytecode-wp-w17t-Lib-code-py-Quitter---init--"
    pyFile := "Lib/code.py"
    pyFns := ["Quitter.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 1 paths, sha256=8c82c92463e2b87c)."
    source := "Lib/code.py:Quitter.__init__"
    status := .proven
    prop := ``w17t_Lib_code_py_Quitter___init___spec
    thm := some ``w17t_Lib_code_py_Quitter___init___wp },
  { id := "bytecode-wp-w17t-Lib-code-py-interact"
    pyFile := "Lib/code.py"
    pyFns := ["interact"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=2004114c9d9a2065)."
    source := "Lib/code.py:interact"
    status := .proven
    prop := ``w17t_Lib_code_py_interact_spec
    thm := some ``w17t_Lib_code_py_interact_wp },
  { id := "bytecode-wp-w17t-Lib-compileall-py-compile-dir"
    pyFile := "Lib/compileall.py"
    pyFns := ["compile_dir"]
    statement := "Certified bytecode WP with E37 blind external spec (9/16 non-trivial mutants killed, 6 paths, sha256=d31bebe4b9747203)."
    source := "Lib/compileall.py:compile_dir"
    status := .proven
    prop := ``w17t_Lib_compileall_py_compile_dir_spec
    thm := some ``w17t_Lib_compileall_py_compile_dir_wp },
  { id := "bytecode-wp-w17t-Lib-compileall-py-compile-path"
    pyFile := "Lib/compileall.py"
    pyFns := ["compile_path"]
    statement := "Certified bytecode WP with E37 blind external spec (8/13 non-trivial mutants killed, 4 paths, sha256=63eb03afae57a6e7)."
    source := "Lib/compileall.py:compile_path"
    status := .proven
    prop := ``w17t_Lib_compileall_py_compile_path_spec
    thm := some ``w17t_Lib_compileall_py_compile_path_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures--base-py--AllCompletedWaiter-add-exception"
    pyFile := "Lib/concurrent/futures/_base.py"
    pyFns := ["_AllCompletedWaiter.add_exception"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=92d58bd9fbe171e8)."
    source := "Lib/concurrent/futures/_base.py:_AllCompletedWaiter.add_exception"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_spec
    thm := some ``w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures--base-py-Future--invoke-callbacks"
    pyFile := "Lib/concurrent/futures/_base.py"
    pyFns := ["Future._invoke_callbacks"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=ff9d3830d19adeea)."
    source := "Lib/concurrent/futures/_base.py:Future._invoke_callbacks"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_spec
    thm := some ``w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures--base-py-Future-cancel"
    pyFile := "Lib/concurrent/futures/_base.py"
    pyFns := ["Future.cancel"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 4 paths, sha256=453ce50439bc32d1)."
    source := "Lib/concurrent/futures/_base.py:Future.cancel"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures__base_py_Future_cancel_spec
    thm := some ``w17t_Lib_concurrent_futures__base_py_Future_cancel_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures--base-py-Future-add-done-callback"
    pyFile := "Lib/concurrent/futures/_base.py"
    pyFns := ["Future.add_done_callback"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=fde4b6f54d14122c)."
    source := "Lib/concurrent/futures/_base.py:Future.add_done_callback"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_spec
    thm := some ``w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-interpreter-py-WorkerContext-finalize"
    pyFile := "Lib/concurrent/futures/interpreter.py"
    pyFns := ["WorkerContext.finalize"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 5 paths, sha256=3f3e7a3a7e1610a0)."
    source := "Lib/concurrent/futures/interpreter.py:WorkerContext.finalize"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_spec
    thm := some ``w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-interpreter-py-InterpreterPoolExecutor---init--"
    pyFile := "Lib/concurrent/futures/interpreter.py"
    pyFns := ["InterpreterPoolExecutor.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=fbbdc48dba5e1a1d)."
    source := "Lib/concurrent/futures/interpreter.py:InterpreterPoolExecutor.__init__"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___spec
    thm := some ``w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-process-py--ThreadWakeup---init--"
    pyFile := "Lib/concurrent/futures/process.py"
    pyFns := ["_ThreadWakeup.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=a1c54d6988b3d3e3)."
    source := "Lib/concurrent/futures/process.py:_ThreadWakeup.__init__"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___spec
    thm := some ``w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-process-py--SafeQueue--on-queue-feeder-error"
    pyFile := "Lib/concurrent/futures/process.py"
    pyFns := ["_SafeQueue._on_queue_feeder_error"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 4 paths, sha256=09b5d0a1acc62cb3)."
    source := "Lib/concurrent/futures/process.py:_SafeQueue._on_queue_feeder_error"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_spec
    thm := some ``w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-process-py--ExecutorManagerThread--join-executor-internals"
    pyFile := "Lib/concurrent/futures/process.py"
    pyFns := ["_ExecutorManagerThread._join_executor_internals"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 7 paths, sha256=b5ca543687795b96)."
    source := "Lib/concurrent/futures/process.py:_ExecutorManagerThread._join_executor_internals"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_spec
    thm := some ``w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-process-py-ProcessPoolExecutor--adjust-process-count"
    pyFile := "Lib/concurrent/futures/process.py"
    pyFns := ["ProcessPoolExecutor._adjust_process_count"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 4 paths, sha256=cc27c71b32da7778)."
    source := "Lib/concurrent/futures/process.py:ProcessPoolExecutor._adjust_process_count"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_spec
    thm := some ``w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-process-py-ProcessPoolExecutor-shutdown"
    pyFile := "Lib/concurrent/futures/process.py"
    pyFns := ["ProcessPoolExecutor.shutdown"]
    statement := "Certified bytecode WP with E37 blind external spec (7/9 non-trivial mutants killed, 15 paths, sha256=99a42647a4059833)."
    source := "Lib/concurrent/futures/process.py:ProcessPoolExecutor.shutdown"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_spec
    thm := some ``w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-process-py-ProcessPoolExecutor--force-shutdown"
    pyFile := "Lib/concurrent/futures/process.py"
    pyFns := ["ProcessPoolExecutor._force_shutdown"]
    statement := "Certified bytecode WP with E37 blind external spec (10/14 non-trivial mutants killed, 8 paths, sha256=87f40e3e6075a11e)."
    source := "Lib/concurrent/futures/process.py:ProcessPoolExecutor._force_shutdown"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_spec
    thm := some ``w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_wp },
  { id := "bytecode-wp-w17t-Lib-concurrent-futures-thread-py-ThreadPoolExecutor--adjust-thread-count"
    pyFile := "Lib/concurrent/futures/thread.py"
    pyFns := ["ThreadPoolExecutor._adjust_thread_count"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 2 paths, sha256=6c0efaa3cdd940f3)."
    source := "Lib/concurrent/futures/thread.py:ThreadPoolExecutor._adjust_thread_count"
    status := .proven
    prop := ``w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_spec
    thm := some ``w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_wp }
]

end PyLean.Bytecode.Wave17t
