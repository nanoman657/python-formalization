import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 4 (Wave4b): 6 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave4b

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w4b_Lib_pathlib___init___py_Path_stat_code (k_1 : Val) : Code :=
{
  name := "stat"
  qualname := "Path.stat"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nReturn the result of the stat() system call on this path, like\nos.stat() does.\n", k_1]
  names := #["os", "stat"]
  localsplusnames := #["self", "follow_symlinks"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w4b_Lib_pathlib___init___py_Path_stat_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_stat_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (k_1 g1 a4 arg0 arg1 callkw6 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_stat_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stat" (rt2) = .ok a4 rt3) →
    (kwNames (k_1) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0, arg1]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (callkw6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w4b_Lib_pathlib___init___py_Path_stat_wp : w4b_Lib_pathlib___init___py_Path_stat_spec := by
  unfold w4b_Lib_pathlib___init___py_Path_stat_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w4b_Lib_pathlib___init___py_Path_rglob_code (k_3 : Val) : Code :=
{
  name := "rglob"
  qualname := "Path.rglob"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 2
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Recursively yield all existing files (of any kind, including\ndirectories) matching the given relative pattern, anywhere in\nthis subtree.\n", .str "pathlib.Path.rglob", .str "**", k_3]
  names := #["sys", "audit", "parser", "join", "glob"]
  localsplusnames := #["self", "pattern", "case_sensitive", "recurse_symlinks"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w4b_Lib_pathlib___init___py_Path_rglob_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_rglob_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt13 rt14 rt19 : Rt) (k_3 g1 a4 arg0 arg1 call5 a8 m10 self11 call12 m15 self16 arg2 arg3 callkw18 : Val) (kw17 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_rglob_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "audit" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "pathlib.Path.rglob", arg0, arg1]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "join" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "**", arg1]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "glob" (rt13) = .ok (m15, self16) rt14) →
    (kwNames (k_3) (rt14) = .ok kw17 (rt14)) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call12, arg2, arg3]) kw17 (rt14) = .ok callkw18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w4b_Lib_pathlib___init___py_Path_rglob_wp : w4b_Lib_pathlib___init___py_Path_rglob_spec := by
  unfold w4b_Lib_pathlib___init___py_Path_rglob_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w4b_Lib_pathlib___init___py_Path_resolve_code (k_1 : Val) : Code :=
{
  name := "resolve"
  qualname := "Path.resolve"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nMake the path absolute, resolving all symlinks on the way and also\nnormalizing it.\n", k_1]
  names := #["with_segments", "os", "path", "realpath"]
  localsplusnames := #["self", "strict"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w4b_Lib_pathlib___init___py_Path_resolve_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_resolve_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "with_segments" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt13 rt15 : Rt) (k_1 arg0 m2 self3 g4 a7 m9 self10 arg1 callkw12 call14 : Val) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_resolve_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "with_segments" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "os" r = .ok g4 { r with rt := rt5 }) →
    (∀ ctx, om.getAttr ctx (g4) "path" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "realpath" (rt6) = .ok (m9, self10) rt8) →
    (kwNames (k_1) (rt8) = .ok kw11 (rt8)) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg0, arg1]) kw11 (rt8) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [callkw12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w4b_Lib_pathlib___init___py_Path_resolve_wp : w4b_Lib_pathlib___init___py_Path_resolve_spec := by
  unfold w4b_Lib_pathlib___init___py_Path_resolve_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w4b_Lib_pathlib___init___py_Path_owner_code (k_1 : Val) : Code :=
{
  name := "owner"
  qualname := "Path.owner"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nReturn the login name of the file owner.\n", k_1]
  names := #["stat", "st_uid", "pwd", "getpwuid", "pw_name"]
  localsplusnames := #["self", "follow_symlinks", "uid"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w4b_Lib_pathlib___init___py_Path_owner_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_owner_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "stat" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt6 rt7 rt10 rt11 rt14 rt15 : Rt) (k_1 arg0 m2 self3 arg1 callkw5 a8 g9 a12 call13 a16 : Val) (kw4 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_owner_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "stat" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (kwNames (k_1) (rt1) = .ok kw4 (rt1)) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) kw4 (rt1) = .ok callkw5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (callkw5) "st_uid" (rt6) = .ok a8 rt7) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "pwd" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "getpwuid" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [a8]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call13) "pw_name" (rt14) = .ok a16 rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (a16) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w4b_Lib_pathlib___init___py_Path_owner_wp : w4b_Lib_pathlib___init___py_Path_owner_spec := by
  unfold w4b_Lib_pathlib___init___py_Path_owner_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w4b_Lib_pathlib___init___py_Path_group_code (k_1 : Val) : Code :=
{
  name := "group"
  qualname := "Path.group"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nReturn the group name of the file gid.\n", k_1]
  names := #["stat", "st_gid", "grp", "getgrgid", "gr_name"]
  localsplusnames := #["self", "follow_symlinks", "gid"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w4b_Lib_pathlib___init___py_Path_group_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_group_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "stat" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt6 rt7 rt10 rt11 rt14 rt15 : Rt) (k_1 arg0 m2 self3 arg1 callkw5 a8 g9 a12 call13 a16 : Val) (kw4 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_group_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "stat" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (kwNames (k_1) (rt1) = .ok kw4 (rt1)) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) kw4 (rt1) = .ok callkw5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (callkw5) "st_gid" (rt6) = .ok a8 rt7) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "grp" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "getgrgid" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [a8]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call13) "gr_name" (rt14) = .ok a16 rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (a16) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w4b_Lib_pathlib___init___py_Path_group_wp : w4b_Lib_pathlib___init___py_Path_group_spec := by
  unfold w4b_Lib_pathlib___init___py_Path_group_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w4b_Lib_pathlib___init___py_Path_chmod_code (k_1 : Val) : Code :=
{
  name := "chmod"
  qualname := "Path.chmod"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\nChange the permissions of the path, like os.chmod().\n", k_1]
  names := #["os", "chmod"]
  localsplusnames := #["self", "mode", "follow_symlinks"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w4b_Lib_pathlib___init___py_Path_chmod_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_chmod_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (k_1 g1 a4 arg0 arg1 arg2 callkw6 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w4b_Lib_pathlib___init___py_Path_chmod_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "chmod" (rt2) = .ok a4 rt3) →
    (kwNames (k_1) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0, arg1, arg2]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w4b_Lib_pathlib___init___py_Path_chmod_wp : w4b_Lib_pathlib___init___py_Path_chmod_spec := by
  unfold w4b_Lib_pathlib___init___py_Path_chmod_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w4b-Lib-pathlib---init---py-Path-stat"
    pyFile := "Lib/pathlib/__init__.py"
    pyFns := ["Path.stat"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=217dce79927291ad)."
    source := "Lib/pathlib/__init__.py:Path.stat"
    status := .proven
    prop := ``w4b_Lib_pathlib___init___py_Path_stat_spec
    thm := some ``w4b_Lib_pathlib___init___py_Path_stat_wp },
  { id := "bytecode-wp-w4b-Lib-pathlib---init---py-Path-rglob"
    pyFile := "Lib/pathlib/__init__.py"
    pyFns := ["Path.rglob"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=3566f1bad8ca397a)."
    source := "Lib/pathlib/__init__.py:Path.rglob"
    status := .proven
    prop := ``w4b_Lib_pathlib___init___py_Path_rglob_spec
    thm := some ``w4b_Lib_pathlib___init___py_Path_rglob_wp },
  { id := "bytecode-wp-w4b-Lib-pathlib---init---py-Path-resolve"
    pyFile := "Lib/pathlib/__init__.py"
    pyFns := ["Path.resolve"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c1a7f35f0e3e7aef)."
    source := "Lib/pathlib/__init__.py:Path.resolve"
    status := .proven
    prop := ``w4b_Lib_pathlib___init___py_Path_resolve_spec
    thm := some ``w4b_Lib_pathlib___init___py_Path_resolve_wp },
  { id := "bytecode-wp-w4b-Lib-pathlib---init---py-Path-owner"
    pyFile := "Lib/pathlib/__init__.py"
    pyFns := ["Path.owner"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4e343ce4ec28f2dd)."
    source := "Lib/pathlib/__init__.py:Path.owner"
    status := .proven
    prop := ``w4b_Lib_pathlib___init___py_Path_owner_spec
    thm := some ``w4b_Lib_pathlib___init___py_Path_owner_wp },
  { id := "bytecode-wp-w4b-Lib-pathlib---init---py-Path-group"
    pyFile := "Lib/pathlib/__init__.py"
    pyFns := ["Path.group"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4e343ce4ec28f2dd)."
    source := "Lib/pathlib/__init__.py:Path.group"
    status := .proven
    prop := ``w4b_Lib_pathlib___init___py_Path_group_spec
    thm := some ``w4b_Lib_pathlib___init___py_Path_group_wp },
  { id := "bytecode-wp-w4b-Lib-pathlib---init---py-Path-chmod"
    pyFile := "Lib/pathlib/__init__.py"
    pyFns := ["Path.chmod"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a5eb79762ff47709)."
    source := "Lib/pathlib/__init__.py:Path.chmod"
    status := .proven
    prop := ``w4b_Lib_pathlib___init___py_Path_chmod_spec
    thm := some ``w4b_Lib_pathlib___init___py_Path_chmod_wp }
]

end PyLean.Bytecode.Wave4b
