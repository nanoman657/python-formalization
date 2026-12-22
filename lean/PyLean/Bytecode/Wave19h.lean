import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTacticExt

/-!
Wave 19 (Wave19h): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp_v3` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave19h

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_code (k_0 : Val) : Code :=
{
  name := "_from_text"
  qualname := "EntryPoints._from_text"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[k_0]
  names := #["Sectioned", "section_pairs"]
  localsplusnames := #["text"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_0 fn1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Sectioned" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 : Rt) (k_0 fn1 g3 m6 self7 arg0 call10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Sectioned" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "section_pairs" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.isTrue ctx (arg0) (rt5) = .ok true rt9) →
    (methodParts (m6) (rt9) = .ok none (rt9)) →
    (isFunction (m6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (fn1) (rt11) = .ok none (rt11)) →
    (isFunction (fn1) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (fn1) (withSelf (call10) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 : Rt) (k_0 fn1 g3 m6 self7 arg0 call10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Sectioned" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "section_pairs" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.isTrue ctx (arg0) (rt5) = .ok false rt9) →
    (methodParts (m6) (rt9) = .ok none (rt9)) →
    (isFunction (m6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.str ""]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (fn1) (rt11) = .ok none (rt11)) →
    (isFunction (fn1) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (fn1) (withSelf (call10) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_wp : w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_spec := by
  unfold w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata___init___py_Distribution_discover_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "discover"
  qualname := "Distribution.discover"
  flags := 218103819
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Return an iterable of Distribution objects for all packages.\n\nPass a ``context`` or pass keyword arguments for constructing\na context.\n\n:context: A ``DistributionFinder.Context`` object.\n:return: Iterable of Distribution objects for packages matching\n  the context.\n", .str "cannot accept context and kwargs", k_2, k_3]
  names := #["ValueError", "DistributionFinder", "Context", "itertools", "chain", "from_iterable", "_discover_resolvers"]
  localsplusnames := #["cls", "context", "kwargs"]
  instrs := #[{ op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_DEREF, arg := 1 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata___init___py_Distribution_discover_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_2 k_3 arg1 dv1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution_discover_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.isTrue ctx (dv1) (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt12 rt14 rt18 rt19 rt20 rt24 rt26 rt28 : Rt) (k_2 k_3 arg1 dv1 dv5 g10 a13 m15 self16 fn17 arg0 m21 self22 call23 call25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution_discover_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.isTrue ctx (dv1) (rt2) = .ok false rt4) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (∀ ctx, om.isTrue ctx (dv5) (rt6) = .ok true rt8) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (dv5) (rt8) = .ok () rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "itertools" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "chain" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "from_iterable" (rt12) = .ok (m15, self16) rt14) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt14 with heap := (rt14).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn17 rt18) →
    ((setFuncAttrBody 8 (.ref (rt14).heap.size) (fn17) : RM Unit) (rt18) = .ok () rt19) →
    (∀ ctx, om.getMethod ctx (arg0) "_discover_resolvers" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (fn17) (rt24) = .ok none (rt24)) →
    (isFunction (fn17) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (fn17) (withSelf (call23) []) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (methodParts (m15) (rt26) = .ok none (rt26)) →
    (isFunction (m15) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (k_2 k_3 arg1 dv1 arg2 g7 call9 ev11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution_discover_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.isTrue ctx (dv1) (rt2) = .ok true rt4) →
    (∀ ctx, om.isTrue ctx (arg2) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "ValueError" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [.str "cannot accept context and kwargs"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 29 } (ev11) (rt12)))

theorem w19h_Lib_importlib_metadata___init___py_Distribution_discover_wp : w19h_Lib_importlib_metadata___init___py_Distribution_discover_spec := by
  unfold w19h_Lib_importlib_metadata___init___py_Distribution_discover_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_code (k_1 : Val) : Code :=
{
  name := "_discover_resolvers"
  qualname := "Distribution._discover_resolvers"
  flags := 218103811
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Search the meta_path for resolvers (MetadataPathFinders).", k_1]
  names := #["sys", "meta_path", "filter"]
  localsplusnames := #["declared"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_1 fn1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 : Rt) (k_1 fn1 g3 a6 call7 g9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "meta_path" (rt4) = .ok a6 rt5) →
    (methodParts (fn1) (rt5) = .ok none (rt5)) →
    (isFunction (fn1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (fn1) (withSelf (a6) []) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "filter" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.none, call7]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_wp : w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_spec := by
  unfold w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_code (k_3 : Val) : Code :=
{
  name := "_read_files_egginfo_installed"
  qualname := "Distribution._read_files_egginfo_installed"
  flags := 218103811
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 2
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nRead installed-files.txt and return lines in a similar\nCSV-parsable format as RECORD: each file must be placed\nrelative to the site-packages directory and must also be\nquoted (since file names can contain literal commas).\n\nThis file is written when the package is installed by pip,\nbut it might not be written for other installation methods.\nAssume the file is accurate if it exists.\n", .str "installed-files.txt", .str "_path", k_3, .str "\"{}\""]
  names := #["read_text", "getattr", "splitlines", "map", "format"]
  localsplusnames := #["self", "text", "paths", "subdir"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .MAKE_CELL, arg := 3 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_DEREF, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_3 arg0 arg3 dv1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[3]? = some arg3 →
    (0 < f.fast.size) →
    (3 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg3)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getMethod ctx (dv1) "read_text" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 rt14 rt16 : Rt) (k_3 arg0 arg3 dv1 m4 self5 call6 g8 dv10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[3]? = some arg3 →
    (0 < f.fast.size) →
    (3 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg3)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getMethod ctx (dv1) "read_text" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "installed-files.txt"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "getattr" r = .ok g8 { r with rt := rt9 }) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [dv10, .str "_path", .none]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (cellSet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (call12) (rt13) = .ok () rt14) →
    (∀ ctx, om.isTrue ctx (call6) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_wp : w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_spec := by
  unfold w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata___init___py__top_level_inferred_code (k_0 : Val) : Code :=
{
  name := "_top_level_inferred"
  qualname := "_top_level_inferred"
  flags := 16777219
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[k_0]
  names := #["set", "map", "_get_toplevel_name", "always_iterable", "files", "filter"]
  localsplusnames := #["dist", "opt_names", "importable_name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata___init___py__top_level_inferred_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py__top_level_inferred_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "set" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (k_0 g1 g3 g5 g7 arg0 a10 call11 call13 call15 fn17 g19 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata___init___py__top_level_inferred_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "set" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "map" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_get_toplevel_name" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "always_iterable" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (arg0) "files" (rt8) = .ok a10 rt9) →
    (methodParts (g7) (rt9) = .ok none (rt9)) →
    (isFunction (g7) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [a10]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g3) (rt12) = .ok none (rt12)) →
    (isFunction (g3) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [g5, call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (g1) (rt14) = .ok none (rt14)) →
    (isFunction (g1) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt16) = .ok fn17 rt18) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "filter" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [fn17, call15]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata___init___py__top_level_inferred_wp : w19h_Lib_importlib_metadata___init___py__top_level_inferred_spec := by
  unfold w19h_Lib_importlib_metadata___init___py__top_level_inferred_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "fold"
  qualname := "RawPolicy.fold"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str " ", k_1, k_2, .str ": ", .str "        "]
  names := #["linesep", "join", "textwrap", "indent", "lstrip", "splitlines"]
  localsplusnames := #["self", "name", "value", "folded"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "linesep" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt11 rt14 rt15 rt19 rt20 rt24 rt26 rt28 rt30 rt31 rt34 : Rt) (k_1 k_2 arg0 a2 m4 self5 g6 a9 arg2 fn10 callkw13 m16 self17 call18 m21 self22 call23 call25 arg1 fmt27 fmt29 a32 fmt33 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "linesep" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "join" (rt1) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "textwrap" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "indent" (rt7) = .ok a9 rt8) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt8) = .ok fn10 rt11) →
    (kwNames (k_2) (rt11) = .ok kw12 (rt11)) →
    (methodParts (a9) (rt11) = .ok none (rt11)) →
    (isFunction (a9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a9) (withSelf (.null) [arg2, .str "        ", fn10]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callkw13) "lstrip" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call18) "splitlines" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m4) (rt24) = .ok none (rt24)) →
    (isFunction (m4) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (arg1) .null (rt26) = .ok fmt27 rt28) →
    (∀ sv, (call25 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (call25) .null (rt28) = .ok fmt29 rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "linesep" (rt30) = .ok a32 rt31) →
    (∀ sv, (a32 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (a32) .null (rt31) = .ok fmt33 rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.str (String.join (([fmt27, Val.str ": ", fmt29, fmt33] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_wp : w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_spec := by
  unfold w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata__adapters_py_Message_json_code (k_1 : Val) : Code :=
{
  name := "json"
  qualname := "Message.json"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 1
  nfreevars := 0
  stacksize := 9
  consts := #[.str "\nConvert PackageMetadata to a JSON-compatible format\nper PEP 0566.\n", k_1]
  names := #["dict", "map", "FoldedCase"]
  localsplusnames := #["self", "transform"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata__adapters_py_Message_json_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (k_1 arg0 fn1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__adapters_py_Message_json_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "dict" r = .error (.exc ev4) { r with rt := rt5 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 9 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 : Rt) (k_1 arg0 fn1 g4 g6 g8 g10 dv12 call14 call16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__adapters_py_Message_json_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "dict" r = .ok g4 { r with rt := rt5 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "map" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "map" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "FoldedCase" r = .ok g10 { r with rt := rt11 }) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (methodParts (g8) (rt13) = .ok none (rt13)) →
    (isFunction (g8) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [g10, dv12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g6) (rt15) = .ok none (rt15)) →
    (isFunction (g6) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [fn1, call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (g4) (rt17) = .ok none (rt17)) →
    (isFunction (g4) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata__adapters_py_Message_json_wp : w19h_Lib_importlib_metadata__adapters_py_Message_json_spec := by
  unfold w19h_Lib_importlib_metadata__adapters_py_Message_json_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata__functools_py_pass_none_code (k_1 : Val) : Code :=
{
  name := "pass_none"
  qualname := "pass_none"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 1
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nWrap func so it's not called if its first param is None\n\n>>> print_text = pass_none(print)\n>>> print_text('text')\ntext\n>>> print_text(None)\n", k_1]
  names := #["functools", "wraps"]
  localsplusnames := #["func", "wrapper"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata__functools_py_pass_none_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__functools_py_pass_none_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } → loadGlobal e "functools" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 : Rt) (k_1 arg0 g1 a4 dv5 call7 fn9 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__functools_py_pass_none_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } → loadGlobal e "functools" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "wraps" (rt2) = .ok a4 rt3) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (methodParts (a4) (rt6) = .ok none (rt6)) →
    (isFunction (a4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [dv5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt8 with heap := (rt8).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt8).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (methodParts (call7) (rt11) = .ok none (rt11)) →
    (isFunction (call7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (call7) (withSelf (fn9) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata__functools_py_pass_none_wp : w19h_Lib_importlib_metadata__functools_py_pass_none_spec := by
  unfold w19h_Lib_importlib_metadata__functools_py_pass_none_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata__itertools_py_bucket___init___code (k_0 : Val) : Code :=
{
  name := "__init__"
  qualname := "bucket.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[k_0]
  names := #["iter", "_it", "_key", "defaultdict", "deque", "_cache", "_validator"]
  localsplusnames := #["self", "iterable", "key", "validator"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata__itertools_py_bucket___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__itertools_py_bucket___init___code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "iter" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt10 rt12 rt13 rt15 rt16 : Rt) (k_0 g1 arg1 call3 arg0 arg2 g7 g9 call11 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__itertools_py_bucket___init___code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "iter" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_it" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_key" (arg2) (rt5) = .ok () rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "defaultdict" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "deque" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cache" (call11) (rt12) = .ok () rt13) →
    (∀ ctx, om.isTrue ctx (arg3) (rt13) = .ok true rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_validator" (arg3) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt10 rt12 rt13 rt15 rt17 rt18 : Rt) (k_0 g1 arg1 call3 arg0 arg2 g7 g9 call11 arg3 fn16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata__itertools_py_bucket___init___code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "iter" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_it" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_key" (arg2) (rt5) = .ok () rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "defaultdict" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "deque" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_cache" (call11) (rt12) = .ok () rt13) →
    (∀ ctx, om.isTrue ctx (arg3) (rt13) = .ok false rt15) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt15) = .ok fn16 rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_validator" (fn16) (rt17) = .ok () rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata__itertools_py_bucket___init___wp : w19h_Lib_importlib_metadata__itertools_py_bucket___init___spec := by
  unfold w19h_Lib_importlib_metadata__itertools_py_bucket___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_metadata_diagnose_py_inspect_code (k_1 : Val) (k_5 : Val) (k_7 : Val) : Code :=
{
  name := "inspect"
  qualname := "inspect"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Inspecting", k_1, .str "Found", .str "packages:", .str " ", k_5, .str ", ", k_7]
  names := #["print", "list", "Distribution", "discover", "len", "join"]
  localsplusnames := #["path", "dists"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_metadata_diagnose_py_inspect_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_5 k_7 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata_diagnose_py_inspect_code k_1 k_5 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 : Rt) (k_1 k_5 k_7 g1 arg0 call3 g5 g7 a10 callkw12 call14 : Val) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_metadata_diagnose_py_inspect_code k_1 k_5 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "Inspecting", arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Distribution" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "discover" (rt8) = .ok a10 rt9) →
    (kwNames (k_1) ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) }) = .ok kw11 ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) })) →
    (methodParts (a10) ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) }) = .ok none ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) })) →
    (isFunction (a10) ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) }) = .ok false ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [.ref (rt9).heap.size]) kw11 ({ rt9 with heap := (rt9).heap.push (.list ([arg0] : List Val).toArray) }) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (g5) (rt13) = .ok none (rt13)) →
    (isFunction (g5) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [callkw12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok false rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_metadata_diagnose_py_inspect_wp : w19h_Lib_importlib_metadata_diagnose_py_inspect_spec := by
  unfold w19h_Lib_importlib_metadata_diagnose_py_inspect_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_code (k_0 : Val) (k_1 : Val) : Code :=
{
  name := "iterdir"
  qualname := "CompatibilityFiles.SpecPath.iterdir"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 1
  nfreevars := 0
  stacksize := 5
  consts := #[k_0, k_1]
  names := #["_reader", "iter", "contents"]
  localsplusnames := #["self"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_0 k_1 arg0 dv1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_code k_0 k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getAttr ctx (dv1) "_reader" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt14 rt16 rt20 rt22 rt24 : Rt) (k_0 k_1 arg0 dv1 a4 g7 fn9 dv12 a15 m17 self18 call19 call21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_code k_0 k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getAttr ctx (dv1) "_reader" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "iter" r = .ok g7 { r with rt := rt8 }) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt8 with heap := (rt8).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt8).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (∀ ctx, om.getAttr ctx (dv12) "_reader" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "contents" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (fn9) (rt20) = .ok none (rt20)) →
    (isFunction (fn9) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (fn9) (withSelf (call19) []) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (methodParts (g7) (rt22) = .ok none (rt22)) →
    (isFunction (g7) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [call21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 : Rt) (k_0 k_1 arg0 dv1 a4 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_code k_0 k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getAttr ctx (dv1) "_reader" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "iter" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [k_1]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_wp : w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_spec := by
  unfold w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_code : Code :=
{
  name := "open"
  qualname := "CompatibilityFiles.SpecPath.open"
  flags := 134217743
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_io_wrapper", "_reader", "open_resource"]
  localsplusnames := #["self", "mode", "args", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_io_wrapper" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt12 rt14 rt15 rt16 rt18 : Rt) (g1 arg0 a4 m6 self7 call8 arg1 arg2 intr11 mp13 arg3 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_io_wrapper" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_reader" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "open_resource" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.none]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.listExtend ctx (.ref (rt9).heap.size) (arg2) ({ rt9 with heap := (rt9).heap.push (.list ([call8, arg1] : List Val).toArray) }) = .ok () rt10) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt9).heap.size) (rt10) = .ok intr11 rt12) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    (∀ ctx, om.dictMerge ctx (mp13) (arg3) (rt15) = .ok none rt16) →
    ((isExactTuple (intr11) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (g1) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (g1) (intr11) (mp13) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (callex17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_wp : w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_spec := by
  unfold w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_code : Code :=
{
  name := "open"
  qualname := "CompatibilityFiles.ChildPath.open"
  flags := 134217743
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_io_wrapper", "_reader", "open_resource", "name"]
  localsplusnames := #["self", "mode", "args", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_io_wrapper" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt11 rt12 rt14 rt16 rt17 rt18 rt20 : Rt) (g1 arg0 a4 m6 self7 a9 call10 arg1 arg2 intr13 mp15 arg3 callex19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_io_wrapper" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_reader" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "open_resource" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.listExtend ctx (.ref (rt11).heap.size) (arg2) ({ rt11 with heap := (rt11).heap.push (.list ([call10, arg1] : List Val).toArray) }) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt11).heap.size) (rt12) = .ok intr13 rt14) →
    (mkDict (rt14) = .ok mp15 rt16) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp15) : RM Unit) (rt16) = .ok () rt17) →
    (∀ ctx, om.dictMerge ctx (mp15) (arg3) (rt17) = .ok none rt18) →
    ((isExactTuple (intr13) : RM Bool) (rt18) = .ok true (rt18)) →
    ((isFunction (g1) : RM Bool) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.callDict ctx (g1) (intr13) (mp15) (rt18) = .ok callex19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (callex19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_wp : w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_spec := by
  unfold w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources__functional_py_contents_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "contents"
  qualname := "contents"
  flags := 67108871
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return an iterable over the named resources within the package.\n\nThe iterable returns :class:`str` resources (e.g. files).\nThe iterable does not recurse into subdirectories.\n", .str "importlib.resources.contents is deprecated. Use files(anchor).iterdir() instead.", k_2, k_3]
  names := #["warnings", "warn", "DeprecationWarning", "_get_resource", "iterdir"]
  localsplusnames := #["anchor", "path_names"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources__functional_py_contents_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__functional_py_contents_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt11 rt13 rt15 rt16 rt20 rt22 : Rt) (k_2 k_3 g1 a4 g5 callkw8 fn10 g12 arg0 arg1 call14 m17 self18 call19 call21 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources__functional_py_contents_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "warn" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "DeprecationWarning" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (methodParts (a4) (rt6) = .ok none (rt6)) →
    (isFunction (a4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "importlib.resources.contents is deprecated. Use files(anchor).iterdir() instead.", g5, Val.int 1]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt9) = .ok fn10 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_get_resource" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg0, arg1]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call14) "iterdir" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (fn10) (rt20) = .ok none (rt20)) →
    (isFunction (fn10) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (fn10) (withSelf (call19) []) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources__functional_py_contents_wp : w19h_Lib_importlib_resources__functional_py_contents_spec := by
  unfold w19h_Lib_importlib_resources__functional_py_contents_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "joinpath"
  qualname := "Traversable.joinpath"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 1
  nfreevars := 0
  stacksize := 8
  consts := #[.str "\nReturn Traversable resolved with any descendants applied.\n\nEach descendant should be a path segment relative to self\nand each may contain multiple levels separated by\n``posixpath.sep`` (``/``).\n", k_1, k_2, .str "Target not found during traversal."]
  names := #["itertools", "chain", "from_iterable", "map", "pathlib", "PurePosixPath", "next", "iterdir", "StopIteration", "TraversalError", "list", "joinpath"]
  localsplusnames := #["self", "descendants", "names", "matches", "match", "target"]
  instrs := #[{ op := .MAKE_CELL, arg := 5 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_DEREF, arg := 5 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 47, 11, 66, 11, 0, 194, 11, 34, 66, 45, 3]
}

def w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg5 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg5 arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (arg0) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_wp : w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_spec := by
  unfold w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___code (k_1 : Val) : Code :=
{
  name := "__init__"
  qualname := "MultiplexedPath.__init__"
  flags := 150994951
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "MultiplexedPath must contain at least one path", k_1, .str "MultiplexedPath only supports directories"]
  names := #["list", "map", "_ensure_traversable", "remove_duplicates", "_paths", "FileNotFoundError", "all", "NotADirectoryError"]
  localsplusnames := #["self", "paths", "message"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 3 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .JUMP_FORWARD, arg := 26 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .JUMP_FORWARD, arg := 22 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt16 rt19 rt21 rt23 rt24 rt27 rt28 rt30 : Rt) (k_1 g1 g3 g5 g7 arg1 call9 call11 call13 arg0 a17 g20 fn22 a25 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "map" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_ensure_traversable" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "remove_duplicates" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (methodParts (g3) (rt10) = .ok none (rt10)) →
    (isFunction (g3) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [g5, call9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g1) (rt12) = .ok none (rt12)) →
    (isFunction (g1) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_paths" (call13) (rt14) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_paths" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok true rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "all" r = .ok g20 { r with rt := rt21 }) →
    (((((if pyIs (rt21) (g20) (.builtin "all") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt21) = .ok fn22 rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "_paths" (rt23) = .ok a25 rt24) →
    (methodParts (fn22) (rt24) = .ok none (rt24)) →
    (isFunction (fn22) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (fn22) (withSelf (a25) []) [] (rt24) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ e, (virtualNext e (call26) (.null) : RM (Option (Val × Val))) (rt27) = .ok none rt28) →
    (∀ ctx, om.isTrue ctx (.bool true) (rt28) = .ok true rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___wp : w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___spec := by
  unfold w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___code (k_1 : Val) : Code :=
{
  name := "__repr__"
  qualname := "MultiplexedPath.__repr__"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str ", ", k_1, .str "MultiplexedPath(", .str ")"]
  names := #["join", "_paths"]
  localsplusnames := #["self", "paths"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx, om.getMethod ctx (.str ", ") "join" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt9 rt11 rt13 : Rt) (k_1 m2 self3 fn4 arg0 a7 call8 call10 fmt12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (.str ", ") "join" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt1) = .ok fn4 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_paths" (rt5) = .ok a7 rt6) →
    (methodParts (fn4) (rt6) = .ok none (rt6)) →
    (isFunction (fn4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (fn4) (withSelf (a7) []) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (m2) (rt9) = .ok none (rt9)) →
    (isFunction (m2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ sv, (call10 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (call10) .null (rt11) = .ok fmt12 rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.str (String.join (([Val.str "MultiplexedPath(", fmt12, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___wp : w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___spec := by
  unfold w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_code : Code :=
{
  name := "open"
  qualname := "ResourceHandle.open"
  flags := 134217743
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "b"]
  names := #["parent", "reader", "open_binary", "name", "io", "TextIOWrapper"]
  localsplusnames := #["self", "mode", "args", "kwargs", "stream"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "parent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt11 rt13 : Rt) (arg0 a2 a4 m6 self7 a9 call10 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "parent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "reader" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "open_binary" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (.str "b") (rt11) = .ok true rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call10) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt11 rt13 rt15 rt16 rt18 rt20 rt22 rt23 rt24 rt26 : Rt) (arg0 a2 a4 m6 self7 a9 call10 arg1 g14 a17 arg2 intr19 mp21 arg3 callex25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "parent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "reader" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "open_binary" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (.str "b") (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "io" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "TextIOWrapper" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.listExtend ctx (.ref (rt16).heap.size) (arg2) ({ rt16 with heap := (rt16).heap.push (.list ([call10] : List Val).toArray) }) = .ok () rt18) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt16).heap.size) (rt18) = .ok intr19 rt20) →
    (mkDict (rt20) = .ok mp21 rt22) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp21) : RM Unit) (rt22) = .ok () rt23) →
    (∀ ctx, om.dictMerge ctx (mp21) (arg3) (rt23) = .ok none rt24) →
    ((isExactTuple (intr19) : RM Bool) (rt24) = .ok true (rt24)) →
    ((isFunction (a17) : RM Bool) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.callDict ctx (a17) (intr19) (mp21) (rt24) = .ok callex25 rt26) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (callex25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_wp : w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_spec := by
  unfold w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_context_py_BaseContext_Value_code (k_1 : Val) : Code :=
{
  name := "Value"
  qualname := "BaseContext.Value"
  flags := 201326599
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Returns a synchronized shared object", k_1, .str "lock", .str "ctx"]
  names := #["sharedctypes", "Value", "get_context"]
  localsplusnames := #["self", "typecode_or_type", "lock", "args", "Value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .IMPORT_NAME, arg := 2 }, { op := .IMPORT_FROM, arg := 1 }, { op := .STORE_FAST, arg := 4 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 2 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_context_py_BaseContext_Value_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (k_1 mod1 impv3 arg1 arg3 intr6 arg2 arg0 ev8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_BaseContext_Value_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx (fr : Frame), om.importName ctx fr "sharedctypes" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "Value" (rt2) = .ok impv3 rt4) →
    (4 < f.fast.size) →
    (∀ ctx, om.listExtend ctx (.ref (rt4).heap.size) (arg3) ({ rt4 with heap := (rt4).heap.push (.list ([arg1] : List Val).toArray) }) = .ok () rt5) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt4).heap.size) (rt5) = .ok intr6 rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "get_context" (rt7) = .error (.exc ev8) rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .error (.exc (ev8)) (excFinalRt P { f with instrPtr := 19 } (ev8) (rt9))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt12 rt14 rt15 rt17 : Rt) (k_1 mod1 impv3 arg1 arg3 intr6 arg2 arg0 m9 self10 call11 mp13 callex16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_BaseContext_Value_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx (fr : Frame), om.importName ctx fr "sharedctypes" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "Value" (rt2) = .ok impv3 rt4) →
    (4 < f.fast.size) →
    (∀ ctx, om.listExtend ctx (.ref (rt4).heap.size) (arg3) ({ rt4 with heap := (rt4).heap.push (.list ([arg1] : List Val).toArray) }) = .ok () rt5) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt4).heap.size) (rt5) = .ok intr6 rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "get_context" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e ([(.str "lock"), (arg2), (.str "ctx"), (call11)]) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    ((isExactTuple (intr6) : RM Bool) (rt15) = .ok true (rt15)) →
    ((isFunction (impv3) : RM Bool) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.callDict ctx (impv3) (intr6) (mp13) (rt15) = .ok callex16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (callex16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_context_py_BaseContext_Value_wp : w19h_Lib_multiprocessing_context_py_BaseContext_Value_spec := by
  unfold w19h_Lib_multiprocessing_context_py_BaseContext_Value_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_context_py_BaseContext_get_context_code : Code :=
{
  name := "get_context"
  qualname := "BaseContext.get_context"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, .str "cannot find context for %r"]
  names := #["_concrete_contexts", "KeyError", "ValueError", "_check_available"]
  localsplusnames := #["self", "method", "ctx"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RAISE_VARARGS, arg := 2 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[137, 13, 40, 0, 168, 31, 65, 7, 3]
}

def w19h_Lib_multiprocessing_context_py_BaseContext_get_context_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg1 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_BaseContext_get_context_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    ((arg1 : Val) ≠ Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_concrete_contexts" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_BaseContext_get_context_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    ((arg1 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 : Rt) (arg1 g1 res3 m6 self7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_BaseContext_get_context_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    ((arg1 : Val) ≠ Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_concrete_contexts" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.binaryOp ctx 26 (g1) (arg1) (rt2) = .ok res3 rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (res3) "_check_available" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (res3) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_context_py_BaseContext_get_context_wp : w19h_Lib_multiprocessing_context_py_BaseContext_get_context_spec := by
  unfold w19h_Lib_multiprocessing_context_py_BaseContext_get_context_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_code (k_1 : Val) : Code :=
{
  name := "get_all_start_methods"
  qualname := "DefaultContext.get_all_start_methods"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Returns a list of the supported start methods, default first.", k_1]
  names := #["_default_context", "get_start_method", "extend", "_concrete_contexts"]
  localsplusnames := #["self", "start_method_names", "default"]
  instrs := #[{ op := .MAKE_CELL, arg := 2 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 2 }, { op := .LOAD_DEREF, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_default_context" ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt11 rt15 rt16 rt18 rt20 rt22 : Rt) (k_1 arg2 arg0 a2 m4 self5 call6 dv9 m12 self13 fn14 g17 call19 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_default_context" ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get_start_method" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call6) (rt7) = .ok () rt8) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt8) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt10).heap.size) "extend" ({ rt10 with heap := (rt10).heap.push (.list ([dv9] : List Val).toArray) }) = .ok (m12, self13) rt11) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt11 with heap := (rt11).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn14 rt15) →
    ((setFuncAttrBody 8 (.ref (rt11).heap.size) (fn14) : RM Unit) (rt15) = .ok () rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_concrete_contexts" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (fn14) (rt18) = .ok none (rt18)) →
    (isFunction (fn14) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (fn14) (withSelf (g17) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (m12) (rt20) = .ok none (rt20)) →
    (isFunction (m12) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.ref (rt10).heap.size) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_wp : w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_spec := by
  unfold w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Namespace.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "_", .str "=", .str "(", .str ", ", .str ")"]
  names := #["list", "__dict__", "items", "startswith", "append", "sort", "__class__", "__name__", "join"]
  localsplusnames := #["self", "items", "temp", "name", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt14 rt15 rt16 rt20 rt21 rt23 rt26 rt27 rt31 rt33 : Rt) (g1 arg0 a4 m6 self7 call8 call10 it12 idx13 m17 self18 call19 a22 a24 m28 self29 call30 : Val) (cv25 cv32 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "items" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g1) (rt9) = .ok none (rt9)) →
    (isFunction (g1) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) ({ rt11 with heap := (rt11).heap.push (.list ([] : List Val).toArray) }) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    (∀ ctx, om.getMethod ctx (.ref (rt11).heap.size) "sort" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (a22) "__name__" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.str ctx (a24) (rt23) = .ok (.str cv25) rt26) →
    (∀ ctx, om.getMethod ctx (.str ", ") "join" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [.ref (rt11).heap.size]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.str ctx (call30) (rt31) = .ok (.str cv32) rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.str (String.join (([Val.str cv25, Val.str "(", Val.str cv32, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___wp : w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___spec := by
  unfold w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_code (k_1 : Val) (k_4 : Val) : Code :=
{
  name := "set_forkserver_preload"
  qualname := "ForkServer.set_forkserver_preload"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set list of module names to try to load in forkserver process.\n\nThe on_error parameter controls how import failures are handled:\n\"ignore\" (default) silently ignores failures, \"warn\" emits warnings,\nand \"fail\" raises exceptions breaking the forkserver context.\n", k_1, .str "module_names must be a list of strings", .str "on_error must be 'ignore', 'warn', or 'fail', not ", k_4]
  names := #["all", "TypeError", "ValueError", "_preload_modules", "_preload_on_error"]
  localsplusnames := #["self", "modules_names", "on_error"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 3 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .JUMP_FORWARD, arg := 16 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .JUMP_FORWARD, arg := 12 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "all" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt11 rt12 rt13 : Rt) (k_1 k_4 g1 fn3 arg1 call5 arg2 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "all" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.builtin "all") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt2) = .ok fn3 rt4) →
    (methodParts (fn3) (rt4) = .ok none (rt4)) →
    (isFunction (fn3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg1) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e, (virtualNext e (call5) (.null) : RM (Option (Val × Val))) (rt6) = .ok none rt7) →
    (∀ ctx, om.isTrue ctx (.bool true) (rt7) = .ok true rt9) →
    (∀ ctx, om.contains ctx (k_4) (arg2) (rt9) = .ok true rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_preload_modules" (arg1) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_preload_on_error" (arg2) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt11 rt13 rt15 rt16 rt17 : Rt) (k_1 k_4 g1 fn3 arg1 call5 item7 idx8 arg2 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "all" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.builtin "all") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt2) = .ok fn3 rt4) →
    (methodParts (fn3) (rt4) = .ok none (rt4)) →
    (isFunction (fn3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg1) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e, (virtualNext e (call5) (.null) : RM (Option (Val × Val))) (rt6) = .ok (some (item7, idx8)) rt9) →
    (∀ ctx, om.isTrue ctx (item7) (rt9) = .ok false rt11) →
    (∀ ctx, om.isTrue ctx (.bool false) (rt11) = .ok true rt13) →
    (∀ ctx, om.contains ctx (k_4) (arg2) (rt13) = .ok true rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_preload_modules" (arg1) (rt15) = .ok () rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "_preload_on_error" (arg2) (rt16) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_wp : w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_spec := by
  unfold w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_forkserver_py__handle_preload_code (k_1 : Val) (k_4 : Val) : Code :=
{
  name := "_handle_preload"
  qualname := "_handle_preload"
  flags := 67108867
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Handle module preloading with configurable error handling.\n\nArgs:\n    preload: List of module names to preload.\n    main_path: Path to __main__ module if '__main__' is in preload.\n    sys_path: sys.path to use for imports (None means use current).\n    sys_argv: sys.argv to use (None means use current).\n    on_error: How to handle import errors (\"ignore\", \"warn\", or \"fail\").\n", k_1, .str "__main__", .str "__main__ from ", k_4, .str "module "]
  names := #["sys", "argv", "path", "process", "current_process", "_inheriting", "spawn", "import_main_path", "Exception", "_handle_import_error", "__import__", "ImportError", "util", "_flush_std_streams"]
  localsplusnames := #["preload", "main_path", "sys_path", "sys_argv", "on_error", "e", "modname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 75 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DELETE_ATTR, arg := 5 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .DELETE_FAST, arg := 5 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 101 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .DELETE_FAST, arg := 5 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DELETE_ATTR, arg := 5 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST, arg := 6 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .DELETE_FAST, arg := 5 }, { op := .JUMP_BACKWARD, arg := 147 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .DELETE_FAST, arg := 5 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 32, 22, 66, 56, 0, 194, 18, 11, 67, 61, 4, 194, 56, 11, 67, 32, 3, 195, 3, 19, 67, 27, 3, 195, 22, 5, 67, 35, 0, 195, 27, 5, 67, 32, 3, 195, 32, 3, 67, 35, 0, 195, 35, 23, 67, 58, 3, 195, 61, 11, 68, 38, 7, 196, 8, 19, 68, 33, 7, 196, 33, 5, 68, 38, 7]
}

def w19h_Lib_multiprocessing_forkserver_py__handle_preload_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_4 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_forkserver_py__handle_preload_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_4 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_forkserver_py__handle_preload_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 rt10 rt11 rt14 : Rt) (k_1 k_4 arg0 arg3 arg2 it5 idx6 g9 a12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_forkserver_py__handle_preload_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    ((arg3 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    (∀ ctx, om.contains ctx (arg0) (.str "__main__") (rt2) = .ok false rt4) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok none rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "util" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "_flush_std_streams" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) []) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_forkserver_py__handle_preload_wp : w19h_Lib_multiprocessing_forkserver_py__handle_preload_spec := by
  unfold w19h_Lib_multiprocessing_forkserver_py__handle_preload_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_managers_py_public_methods_code : Code :=
{
  name := "public_methods"
  qualname := "public_methods"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\nReturn a list of names of methods of `obj` which do not start with '_'\n", .str "_"]
  names := #["all_methods"]
  localsplusnames := #["obj", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 17 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[142, 28, 45, 4]
}

def w19h_Lib_multiprocessing_managers_py_public_methods_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_public_methods_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "all_methods" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 : Rt) (g1 arg0 call3 arg1 it5 idx6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_public_methods_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "all_methods" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok none rt8) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.ref (rt4).heap.size) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_managers_py_public_methods_wp : w19h_Lib_multiprocessing_managers_py_public_methods_spec := by
  unfold w19h_Lib_multiprocessing_managers_py_public_methods_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_code (k_2 : Val) : Code :=
{
  name := "_decref"
  qualname := "BaseProxy._decref"
  flags := 134217731
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str "DECREF %r", k_2, .str "decref", .str "... decref failed %s", .str "DECREF %r -- manager already shutdown", .str "connection", .str "thread %r has no more proxies so closing conn"]
  names := #["discard", "value", "State", "STARTED", "util", "debug", "id", "address", "dispatch", "Exception", "hasattr", "threading", "current_thread", "name", "connection", "close"]
  localsplusnames := #["token", "serial", "authkey", "state", "tls", "idset", "_Client", "conn", "e"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 33 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 103 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 83 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .DELETE_ATTR, arg := 14 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 8 }, { op := .DELETE_FAST, arg := 8 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 151 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 8 }, { op := .DELETE_FAST, arg := 8 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[183, 65, 14, 68, 23, 0, 196, 23, 11, 69, 3, 3, 196, 34, 23, 68, 62, 3, 196, 62, 5, 69, 3, 3]
}

def w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.getMethod ctx (arg5) "discard" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt13 rt14 rt18 rt20 rt21 rt24 rt26 : Rt) (k_2 arg5 m2 self3 arg1 call4 arg3 g6 a9 arg0 a11 call12 arg6 a15 arg2 callkw17 g19 a22 call23 : Val) (kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_code k_2) →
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
    (∀ ctx, om.getMethod ctx (arg5) "discard" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ((arg3 : Val) = Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "util" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "debug" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "id" (rt8) = .ok a11 rt10) →
    (methodParts (a9) (rt10) = .ok none (rt10)) →
    (isFunction (a9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (a9) (withSelf (.null) [.str "DECREF %r", a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "address" (rt13) = .ok a15 rt14) →
    (kwNames (k_2) (rt14) = .ok kw16 (rt14)) →
    (methodParts (arg6) (rt14) = .ok none (rt14)) →
    (isFunction (arg6) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (arg6) (withSelf (.null) [a15, arg2]) kw16 (rt14) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "dispatch" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "id" (rt20) = .ok a22 rt21) →
    (methodParts (g19) ({ rt21 with heap := (rt21).heap.push (.tuple ([a22] : List Val).toArray) }) = .ok none ({ rt21 with heap := (rt21).heap.push (.tuple ([a22] : List Val).toArray) })) →
    (isFunction (g19) ({ rt21 with heap := (rt21).heap.push (.tuple ([a22] : List Val).toArray) }) = .ok false ({ rt21 with heap := (rt21).heap.push (.tuple ([a22] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [callkw17, .none, .str "decref", .ref (rt21).heap.size]) [] ({ rt21 with heap := (rt21).heap.push (.tuple ([a22] : List Val).toArray) }) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg5) (rt24) = .ok true rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_wp : w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_spec := by
  unfold w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_managers_py_RebuildProxy_code : Code :=
{
  name := "RebuildProxy"
  qualname := "RebuildProxy"
  flags := 67108867
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nFunction used for unpickling proxy objects.\n", .str "_manager_server", .str "Rebuild a proxy owned by manager, token=%r", .str "manager_owned", .str "incref", .str "_inheriting"]
  names := #["getattr", "process", "current_process", "address", "util", "debug", "id", "id_to_local_proxy_obj", "id_to_obj", "pop"]
  localsplusnames := #["func", "token", "serializer", "kwds", "server", "incref"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 135 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 108 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BUILD_MAP, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_managers_py_RebuildProxy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_RebuildProxy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt17 rt19 rt21 rt22 rt23 rt25 : Rt) (g1 g3 a6 call7 call9 arg3 m14 self15 call16 arg0 arg1 arg2 mp20 callex24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_RebuildProxy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "process" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "current_process" (rt4) = .ok a6 rt5) →
    (methodParts (a6) (rt5) = .ok none (rt5)) →
    (isFunction (a6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) []) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call7, .str "_manager_server", .none]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ ctx, om.getMethod ctx (arg3) "pop" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [.str "incref", .bool true]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok false rt19) →
    (5 < f.fast.size) →
    (mkDict ({ rt19 with heap := (rt19).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "incref"), (call16)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    (∀ ctx, om.dictMerge ctx (mp20) (arg3) (rt22) = .ok none rt23) →
    ((isExactTuple (.ref (rt19).heap.size) : RM Bool) (rt23) = .ok true (rt23)) →
    ((isFunction (arg0) : RM Bool) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.callDict ctx (arg0) (.ref (rt19).heap.size) (mp20) (rt23) = .ok callex24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (callex24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_managers_py_RebuildProxy_wp : w19h_Lib_multiprocessing_managers_py_RebuildProxy_spec := by
  unfold w19h_Lib_multiprocessing_managers_py_RebuildProxy_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_managers_py_Namespace___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Namespace.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "_", .str "=", .str "(", .str ", ", .str ")"]
  names := #["list", "__dict__", "items", "startswith", "append", "sort", "__class__", "__name__", "join"]
  localsplusnames := #["self", "items", "temp", "name", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_managers_py_Namespace___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_Namespace___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt14 rt15 rt16 rt20 rt21 rt23 rt26 rt27 rt31 rt33 : Rt) (g1 arg0 a4 m6 self7 call8 call10 it12 idx13 m17 self18 call19 a22 a24 m28 self29 call30 : Val) (cv25 cv32 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_Namespace___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "items" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g1) (rt9) = .ok none (rt9)) →
    (isFunction (g1) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) ({ rt11 with heap := (rt11).heap.push (.list ([] : List Val).toArray) }) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    (∀ ctx, om.getMethod ctx (.ref (rt11).heap.size) "sort" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (a22) "__name__" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.str ctx (a24) (rt23) = .ok (.str cv25) rt26) →
    (∀ ctx, om.getMethod ctx (.str ", ") "join" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [.ref (rt11).heap.size]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.str ctx (call30) (rt31) = .ok (.str cv32) rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.str (String.join (([Val.str cv25, Val.str "(", Val.str cv32, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_managers_py_Namespace___repr___wp : w19h_Lib_multiprocessing_managers_py_Namespace___repr___spec := by
  unfold w19h_Lib_multiprocessing_managers_py_Namespace___repr___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___code : Code :=
{
  name := "__init__"
  qualname := "SharedMemoryServer.__init__"
  flags := 134217743
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "shm_", .str "_", .str "SharedMemoryServer started by pid "]
  names := #["Server", "__init__", "address", "isinstance", "bytes", "os", "fsdecode", "_SharedMemoryTracker", "getpid", "shared_memory_context", "util", "debug"]
  localsplusnames := #["self", "args", "kwargs", "address"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Server" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt10 rt11 rt13 rt14 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt36 rt38 rt39 rt42 rt44 rt46 rt48 : Rt) (g1 a4 arg0 arg1 intr6 mp8 arg2 callex12 a15 g16 g18 call20 g24 fmt26 g28 call30 fmt32 call34 g37 a40 g41 call43 fmt45 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Server" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "__init__" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.listExtend ctx (.ref (rt3).heap.size) (arg1) ({ rt3 with heap := (rt3).heap.push (.list ([arg0] : List Val).toArray) }) = .ok () rt5) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt3).heap.size) (rt5) = .ok intr6 rt7) →
    (mkDict (rt7) = .ok mp8 rt9) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp8) : RM Unit) (rt9) = .ok () rt10) →
    (∀ ctx, om.dictMerge ctx (mp8) (arg2) (rt10) = .ok none rt11) →
    ((isExactTuple (intr6) : RM Bool) (rt11) = .ok true (rt11)) →
    ((isFunction (a4) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.callDict ctx (a4) (intr6) (mp8) (rt11) = .ok callex12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "address" (rt13) = .ok a15 rt14) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g16 { r with rt := rt17 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "bytes" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g16) (rt19) = .ok none (rt19)) →
    (isFunction (g16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [a15, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call20) (rt21) = .ok false rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_SharedMemoryTracker" r = .ok g24 { r with rt := rt25 }) →
    (∀ sv, (a15 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (a15) .null (rt25) = .ok fmt26 rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "getpid" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ sv, (call30 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (call30) .null (rt31) = .ok fmt32 rt33) →
    (methodParts (g24) (rt33) = .ok none (rt33)) →
    (isFunction (g24) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [.str (String.join (([Val.str "shm_", fmt26, Val.str "_", fmt32] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "shared_memory_context" (call34) (rt35) = .ok () rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "util" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (g37) "debug" (rt38) = .ok a40 rt39) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "getpid" r = .ok g41 { r with rt := rt42 }) →
    (methodParts (g41) (rt42) = .ok none (rt42)) →
    (isFunction (g41) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (g41) (withSelf (.null) []) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ sv, (call43 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (call43) .null (rt44) = .ok fmt45 rt46) →
    (methodParts (a40) (rt46) = .ok none (rt46)) →
    (isFunction (a40) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (a40) (withSelf (.null) [.str (String.join (([Val.str "SharedMemoryServer started by pid ", fmt45] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___wp : w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___spec := by
  unfold w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_code : Code :=
{
  name := "_get_worker_sentinels"
  qualname := "Pool._get_worker_sentinels"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "sentinel"]
  names := #["hasattr", "sentinel"]
  localsplusnames := #["workers", "worker"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[133, 43, 51, 4]
}

def w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { tracebackHere P { f with instrPtr := 7 } (ev1) (rt2) with pyRecursionRemaining := (tracebackHere P { f with instrPtr := 7 } (ev1) (rt2)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (arg0 arg1 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt12 rt13 : Rt) (arg0 arg1 it1 idx2 item4 idx5 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [item4, .str "sentinel"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    ((rt12).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_wp : w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_spec := by
  unfold w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def entries : List Entry := [
  { id := "bytecode-wp-w19h-Lib-importlib-metadata---init---py-EntryPoints--from-text"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoints._from_text"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=1309c3cc589b3984)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoints._from_text"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_spec
    thm := some ``w19h_Lib_importlib_metadata___init___py_EntryPoints__from_text_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata---init---py-Distribution-discover"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["Distribution.discover"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 3 paths, sha256=8377124ca677846b)."
    source := "Lib/importlib/metadata/__init__.py:Distribution.discover"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata___init___py_Distribution_discover_spec
    thm := some ``w19h_Lib_importlib_metadata___init___py_Distribution_discover_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata---init---py-Distribution--discover-resolvers"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["Distribution._discover_resolvers"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=d830a076334538d9)."
    source := "Lib/importlib/metadata/__init__.py:Distribution._discover_resolvers"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_spec
    thm := some ``w19h_Lib_importlib_metadata___init___py_Distribution__discover_resolvers_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata---init---py-Distribution--read-files-egginfo-installed"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["Distribution._read_files_egginfo_installed"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 2 paths, sha256=e2d2ad7d31836c09)."
    source := "Lib/importlib/metadata/__init__.py:Distribution._read_files_egginfo_installed"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_spec
    thm := some ``w19h_Lib_importlib_metadata___init___py_Distribution__read_files_egginfo_installed_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata---init---py--top-level-inferred"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["_top_level_inferred"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=4baaea168760d311)."
    source := "Lib/importlib/metadata/__init__.py:_top_level_inferred"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata___init___py__top_level_inferred_spec
    thm := some ``w19h_Lib_importlib_metadata___init___py__top_level_inferred_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata--adapters-py-RawPolicy-fold"
    pyFile := "Lib/importlib/metadata/_adapters.py"
    pyFns := ["RawPolicy.fold"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=e945a5d1e521cbbb)."
    source := "Lib/importlib/metadata/_adapters.py:RawPolicy.fold"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_spec
    thm := some ``w19h_Lib_importlib_metadata__adapters_py_RawPolicy_fold_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata--adapters-py-Message-json"
    pyFile := "Lib/importlib/metadata/_adapters.py"
    pyFns := ["Message.json"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=a43088e44bd0c889)."
    source := "Lib/importlib/metadata/_adapters.py:Message.json"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata__adapters_py_Message_json_spec
    thm := some ``w19h_Lib_importlib_metadata__adapters_py_Message_json_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata--functools-py-pass-none"
    pyFile := "Lib/importlib/metadata/_functools.py"
    pyFns := ["pass_none"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=5f91ce43cdca2dbb)."
    source := "Lib/importlib/metadata/_functools.py:pass_none"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata__functools_py_pass_none_spec
    thm := some ``w19h_Lib_importlib_metadata__functools_py_pass_none_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata--itertools-py-bucket---init--"
    pyFile := "Lib/importlib/metadata/_itertools.py"
    pyFns := ["bucket.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=dd52c88e68eba296)."
    source := "Lib/importlib/metadata/_itertools.py:bucket.__init__"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata__itertools_py_bucket___init___spec
    thm := some ``w19h_Lib_importlib_metadata__itertools_py_bucket___init___wp },
  { id := "bytecode-wp-w19h-Lib-importlib-metadata-diagnose-py-inspect"
    pyFile := "Lib/importlib/metadata/diagnose.py"
    pyFns := ["inspect"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 2 paths, sha256=2c27871fe787261c)."
    source := "Lib/importlib/metadata/diagnose.py:inspect"
    status := .proven
    prop := ``w19h_Lib_importlib_metadata_diagnose_py_inspect_spec
    thm := some ``w19h_Lib_importlib_metadata_diagnose_py_inspect_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources--adapters-py-CompatibilityFiles-SpecPath-iterdir"
    pyFile := "Lib/importlib/resources/_adapters.py"
    pyFns := ["CompatibilityFiles.SpecPath.iterdir"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=4da6d1fda4789f71)."
    source := "Lib/importlib/resources/_adapters.py:CompatibilityFiles.SpecPath.iterdir"
    status := .proven
    prop := ``w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_spec
    thm := some ``w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_iterdir_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources--adapters-py-CompatibilityFiles-SpecPath-open"
    pyFile := "Lib/importlib/resources/_adapters.py"
    pyFns := ["CompatibilityFiles.SpecPath.open"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7475eca17932984a)."
    source := "Lib/importlib/resources/_adapters.py:CompatibilityFiles.SpecPath.open"
    status := .proven
    prop := ``w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_spec
    thm := some ``w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_SpecPath_open_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources--adapters-py-CompatibilityFiles-ChildPath-open"
    pyFile := "Lib/importlib/resources/_adapters.py"
    pyFns := ["CompatibilityFiles.ChildPath.open"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=daffbcee972e6f49)."
    source := "Lib/importlib/resources/_adapters.py:CompatibilityFiles.ChildPath.open"
    status := .proven
    prop := ``w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_spec
    thm := some ``w19h_Lib_importlib_resources__adapters_py_CompatibilityFiles_ChildPath_open_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources--functional-py-contents"
    pyFile := "Lib/importlib/resources/_functional.py"
    pyFns := ["contents"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=e71a107df6275e69)."
    source := "Lib/importlib/resources/_functional.py:contents"
    status := .proven
    prop := ``w19h_Lib_importlib_resources__functional_py_contents_spec
    thm := some ``w19h_Lib_importlib_resources__functional_py_contents_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources-abc-py-Traversable-joinpath"
    pyFile := "Lib/importlib/resources/abc.py"
    pyFns := ["Traversable.joinpath"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 2 paths, sha256=2481041c3f34ecad)."
    source := "Lib/importlib/resources/abc.py:Traversable.joinpath"
    status := .proven
    prop := ``w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_spec
    thm := some ``w19h_Lib_importlib_resources_abc_py_Traversable_joinpath_wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources-readers-py-MultiplexedPath---init--"
    pyFile := "Lib/importlib/resources/readers.py"
    pyFns := ["MultiplexedPath.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 2 paths, sha256=92db00af8f48d7e9)."
    source := "Lib/importlib/resources/readers.py:MultiplexedPath.__init__"
    status := .proven
    prop := ``w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___spec
    thm := some ``w19h_Lib_importlib_resources_readers_py_MultiplexedPath___init___wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources-readers-py-MultiplexedPath---repr--"
    pyFile := "Lib/importlib/resources/readers.py"
    pyFns := ["MultiplexedPath.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=a40a30cfe36d6ccb)."
    source := "Lib/importlib/resources/readers.py:MultiplexedPath.__repr__"
    status := .proven
    prop := ``w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___spec
    thm := some ``w19h_Lib_importlib_resources_readers_py_MultiplexedPath___repr___wp },
  { id := "bytecode-wp-w19h-Lib-importlib-resources-simple-py-ResourceHandle-open"
    pyFile := "Lib/importlib/resources/simple.py"
    pyFns := ["ResourceHandle.open"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=01607115132efee5)."
    source := "Lib/importlib/resources/simple.py:ResourceHandle.open"
    status := .proven
    prop := ``w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_spec
    thm := some ``w19h_Lib_importlib_resources_simple_py_ResourceHandle_open_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-context-py-BaseContext-Value"
    pyFile := "Lib/multiprocessing/context.py"
    pyFns := ["BaseContext.Value"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=b40d3a86421baebf)."
    source := "Lib/multiprocessing/context.py:BaseContext.Value"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_context_py_BaseContext_Value_spec
    thm := some ``w19h_Lib_multiprocessing_context_py_BaseContext_Value_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-context-py-BaseContext-get-context"
    pyFile := "Lib/multiprocessing/context.py"
    pyFns := ["BaseContext.get_context"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 3 paths, sha256=b785e0cdd3319b97)."
    source := "Lib/multiprocessing/context.py:BaseContext.get_context"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_context_py_BaseContext_get_context_spec
    thm := some ``w19h_Lib_multiprocessing_context_py_BaseContext_get_context_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-context-py-DefaultContext-get-all-start-methods"
    pyFile := "Lib/multiprocessing/context.py"
    pyFns := ["DefaultContext.get_all_start_methods"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f3dbd95bb4708f5c)."
    source := "Lib/multiprocessing/context.py:DefaultContext.get_all_start_methods"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_spec
    thm := some ``w19h_Lib_multiprocessing_context_py_DefaultContext_get_all_start_methods_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-dummy---init---py-Namespace---repr--"
    pyFile := "Lib/multiprocessing/dummy/__init__.py"
    pyFns := ["Namespace.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=39ce3116ceb8685d)."
    source := "Lib/multiprocessing/dummy/__init__.py:Namespace.__repr__"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___spec
    thm := some ``w19h_Lib_multiprocessing_dummy___init___py_Namespace___repr___wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-forkserver-py-ForkServer-set-forkserver-preload"
    pyFile := "Lib/multiprocessing/forkserver.py"
    pyFns := ["ForkServer.set_forkserver_preload"]
    statement := "Certified bytecode WP with E37 blind external spec (10/12 non-trivial mutants killed, 3 paths, sha256=9292f142202a864f)."
    source := "Lib/multiprocessing/forkserver.py:ForkServer.set_forkserver_preload"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_spec
    thm := some ``w19h_Lib_multiprocessing_forkserver_py_ForkServer_set_forkserver_preload_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-forkserver-py--handle-preload"
    pyFile := "Lib/multiprocessing/forkserver.py"
    pyFns := ["_handle_preload"]
    statement := "Certified bytecode WP with E37 blind external spec (9/15 non-trivial mutants killed, 3 paths, sha256=144f329bb3114d8b)."
    source := "Lib/multiprocessing/forkserver.py:_handle_preload"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_forkserver_py__handle_preload_spec
    thm := some ``w19h_Lib_multiprocessing_forkserver_py__handle_preload_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-managers-py-public-methods"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["public_methods"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=2384965bcde75c77)."
    source := "Lib/multiprocessing/managers.py:public_methods"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_managers_py_public_methods_spec
    thm := some ``w19h_Lib_multiprocessing_managers_py_public_methods_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-managers-py-BaseProxy--decref"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BaseProxy._decref"]
    statement := "Certified bytecode WP with E37 blind external spec (6/10 non-trivial mutants killed, 2 paths, sha256=bead286bc0f5ab7b)."
    source := "Lib/multiprocessing/managers.py:BaseProxy._decref"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_spec
    thm := some ``w19h_Lib_multiprocessing_managers_py_BaseProxy__decref_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-managers-py-RebuildProxy"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["RebuildProxy"]
    statement := "Certified bytecode WP with E37 blind external spec (10/12 non-trivial mutants killed, 2 paths, sha256=134dff58155a139d)."
    source := "Lib/multiprocessing/managers.py:RebuildProxy"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_managers_py_RebuildProxy_spec
    thm := some ``w19h_Lib_multiprocessing_managers_py_RebuildProxy_wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-managers-py-Namespace---repr--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["Namespace.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=39ce3116ceb8685d)."
    source := "Lib/multiprocessing/managers.py:Namespace.__repr__"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_managers_py_Namespace___repr___spec
    thm := some ``w19h_Lib_multiprocessing_managers_py_Namespace___repr___wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-managers-py-SharedMemoryServer---init--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["SharedMemoryServer.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 2 paths, sha256=7edac3903ff6f78c)."
    source := "Lib/multiprocessing/managers.py:SharedMemoryServer.__init__"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___spec
    thm := some ``w19h_Lib_multiprocessing_managers_py_SharedMemoryServer___init___wp },
  { id := "bytecode-wp-w19h-Lib-multiprocessing-pool-py-Pool--get-worker-sentinels"
    pyFile := "Lib/multiprocessing/pool.py"
    pyFns := ["Pool._get_worker_sentinels"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=7ff0c662aac91e83)."
    source := "Lib/multiprocessing/pool.py:Pool._get_worker_sentinels"
    status := .proven
    prop := ``w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_spec
    thm := some ``w19h_Lib_multiprocessing_pool_py_Pool__get_worker_sentinels_wp }
]

end PyLean.Bytecode.Wave19h
