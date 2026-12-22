import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTacticExt

/-!
Wave 19 (Wave19i): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp_v3` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave19i

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w19i_Lib_fileinput_py_hook_encoded_code (k_0 : Val) : Code :=
{
  name := "hook_encoded"
  qualname := "hook_encoded"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 2
  nfreevars := 0
  stacksize := 2
  consts := #[k_0]
  names := #[]
  localsplusnames := #["encoding", "errors", "openhook"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_fileinput_py_hook_encoded_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 : Rt) (k_0 arg0 arg1 fn1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_fileinput_py_hook_encoded_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) } with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }

theorem w19i_Lib_fileinput_py_hook_encoded_wp : w19i_Lib_fileinput_py_hook_encoded_spec := by
  unfold w19i_Lib_fileinput_py_hook_encoded_spec
  intros
  bytecode_wp_v3


def w19i_Lib_http_cookies_py__has_control_character_code (k_1 : Val) : Code :=
{
  name := "_has_control_character"
  qualname := "_has_control_character"
  flags := 67108871
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Detects control characters within a value.\nSupports any type, as header values can be any type.\n", k_1]
  names := #["any"]
  localsplusnames := #["val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 4 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_http_cookies_py__has_control_character_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_http_cookies_py__has_control_character_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "any" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 : Rt) (k_1 g1 fn3 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_http_cookies_py__has_control_character_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "any" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.builtin "any") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt2) = .ok fn3 rt4) →
    (methodParts (fn3) (rt4) = .ok none (rt4)) →
    (isFunction (fn3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg0) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e, (virtualNext e (call5) (.null) : RM (Option (Val × Val))) (rt6) = .ok none rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.bool false) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt11 : Rt) (k_1 g1 fn3 arg0 call5 item7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_http_cookies_py__has_control_character_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "any" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.builtin "any") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt2) = .ok fn3 rt4) →
    (methodParts (fn3) (rt4) = .ok none (rt4)) →
    (isFunction (fn3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg0) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e, (virtualNext e (call5) (.null) : RM (Option (Val × Val))) (rt6) = .ok (some (item7, idx8)) rt9) →
    (∀ ctx, om.isTrue ctx (item7) (rt9) = .ok true rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.bool true) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w19i_Lib_http_cookies_py__has_control_character_wp : w19i_Lib_http_cookies_py__has_control_character_spec := by
  unfold w19i_Lib_http_cookies_py__has_control_character_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib__bootstrap_external_py__path_join_code : Code :=
{
  name := "_path_join"
  qualname := "_path_join"
  flags := 67108871
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Replacement for os.path.join()."]
  names := #["path_sep", "join", "rstrip", "path_separators"]
  localsplusnames := #["path_parts", "part"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 17 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[148, 41, 65, 4, 8]
}

def w19i_Lib_importlib__bootstrap_external_py__path_join_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib__bootstrap_external_py__path_join_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "path_sep" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt8 rt9 rt11 : Rt) (g1 m4 self5 arg0 arg1 it6 idx7 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib__bootstrap_external_py__path_join_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "path_sep" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "join" (rt2) = .ok (m4, self5) rt3) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    (1 < f.fast.size) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.ref (rt3).heap.size]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt8 rt11 rt13 rt14 rt16 : Rt) (g1 m4 self5 arg0 arg1 it6 idx7 item9 idx10 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib__bootstrap_external_py__path_join_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "path_sep" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "join" (rt2) = .ok (m4, self5) rt3) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item9) (rt11) = .ok false rt13) →
    ((rt13).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    (1 < f.fast.size) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.ref (rt3).heap.size]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib__bootstrap_external_py__path_join_wp : w19i_Lib_importlib__bootstrap_external_py__path_join_spec := by
  unfold w19i_Lib_importlib__bootstrap_external_py__path_join_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_code (k_1 : Val) : Code :=
{
  name := "find_distributions"
  qualname := "PathFinder.find_distributions"
  flags := 201326607
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nFind distributions.\n\nReturn an iterable of all Distribution instances capable of\nloading the metadata for packages matching ``context.name``\n(or all names if ``None`` indicated) along the paths in the list\nof directories ``context.path``.\n", k_1]
  names := #["importlib.metadata", "MetadataPathFinder", "find_distributions"]
  localsplusnames := #["args", "kwargs", "MetadataPathFinder"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .IMPORT_NAME, arg := 2 }, { op := .IMPORT_FROM, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (k_1 mod1 impv3 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "importlib.metadata" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "MetadataPathFinder" (rt2) = .ok impv3 rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (impv3) "find_distributions" (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 9 } (ev5) (rt6))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt10 rt12 : Rt) (k_1 mod1 impv3 a6 arg0 mp7 arg1 callex11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx (fr : Frame), om.importName ctx fr "importlib.metadata" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "MetadataPathFinder" (rt2) = .ok impv3 rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (impv3) "find_distributions" (rt4) = .ok a6 rt5) →
    (mkDict (rt5) = .ok mp7 rt8) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp7) : RM Unit) (rt8) = .ok () rt9) →
    (∀ ctx, om.dictMerge ctx (mp7) (arg1) (rt9) = .ok none rt10) →
    ((isExactTuple (arg0) : RM Bool) (rt10) = .ok true (rt10)) →
    ((isFunction (a6) : RM Bool) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.callDict ctx (a6) (arg0) (mp7) (rt10) = .ok callex11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (callex11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_wp : w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_spec := by
  unfold w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_code (k_1 : Val) : Code :=
{
  name := "matches"
  qualname := "EntryPoint.matches"
  flags := 218103819
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nEntryPoint matches the given parameters.\n\n>>> ep = EntryPoint(group='foo', name='bar', value='bing:bong [extra1, extra2]')\n>>> ep.matches(group='foo')\nTrue\n>>> ep.matches(name='bar', value='bing:bong [extra1, extra2]')\nTrue\n>>> ep.matches(group='foo', name='other')\nFalse\n>>> ep.matches()\nTrue\n>>> ep.matches(extras=['extra1', 'extra2'])\nTrue\n>>> ep.matches(module='bing')\nTrue\n>>> ep.matches(attr='bong')\nTrue\n", k_1]
  names := #["_disallow_dist", "all", "map", "operator", "eq", "values"]
  localsplusnames := #["self", "params", "attrs"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_1 arg0 dv1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getMethod ctx (dv1) "_disallow_dist" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 rt14 rt16 rt18 rt19 rt21 rt25 rt27 rt29 : Rt) (k_1 arg0 dv1 m4 self5 arg1 call6 fn8 call11 g13 g15 g17 a20 m22 self23 call24 call26 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (∀ ctx, om.getMethod ctx (dv1) "_disallow_dist" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt7 with heap := (rt7).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn8 rt9) →
    ((setFuncAttrBody 8 (.ref (rt7).heap.size) (fn8) : RM Unit) (rt9) = .ok () rt10) →
    (methodParts (fn8) (rt10) = .ok none (rt10)) →
    (isFunction (fn8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (fn8) (withSelf (arg1) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "all" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "map" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "operator" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "eq" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (arg1) "values" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) []) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (g15) (rt25) = .ok none (rt25)) →
    (isFunction (g15) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [a20, call24, call11]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (g13) (rt27) = .ok none (rt27)) →
    (isFunction (g13) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_wp : w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_EntryPoints_select_code (k_1 : Val) : Code :=
{
  name := "select"
  qualname := "EntryPoints.select"
  flags := 218103819
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 1
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nSelect entry points from self that match the\ngiven parameters (typically group and/or name).\n", k_1]
  names := #["EntryPoints"]
  localsplusnames := #["self", "params"]
  instrs := #[{ op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_EntryPoints_select_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_EntryPoints_select_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } → loadGlobal e "EntryPoints" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (k_1 arg1 g1 fn3 arg0 call6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_EntryPoints_select_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } → loadGlobal e "EntryPoints" r = .ok g1 { r with rt := rt2 }) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (fn3) (rt5) = .ok none (rt5)) →
    (isFunction (fn3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg0) []) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_EntryPoints_select_wp : w19i_Lib_importlib_metadata___init___py_EntryPoints_select_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_EntryPoints_select_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_code (k_0 : Val) : Code :=
{
  name := "_from_text_for"
  qualname := "EntryPoints._from_text_for"
  flags := 150994947
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 6
  consts := #[k_0]
  names := #["_from_text"]
  localsplusnames := #["cls", "text", "dist"]
  instrs := #[{ op := .MAKE_CELL, arg := 2 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (k_0 arg2 arg0 fn1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "_from_text" (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 11 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt8 rt10 rt12 : Rt) (k_0 arg2 arg0 fn1 m5 self6 arg1 call7 call9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "_from_text" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (fn1) (rt8) = .ok none (rt8)) →
    (isFunction (fn1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (fn1) (withSelf (call7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (methodParts (arg0) (rt10) = .ok none (rt10)) →
    (isFunction (arg0) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [call9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_wp : w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_Distribution__load_json_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "_load_json"
  qualname := "Distribution._load_json"
  flags := 150994947
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0), k_1, k_2]
  names := #["json", "pass_none", "loads", "read_text"]
  localsplusnames := #["self", "filename", "json"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_Distribution__load_json_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_1 k_2 mod1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_Distribution__load_json_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "json" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "pass_none" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 6 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt13 rt15 rt18 : Rt) (k_1 k_2 mod1 g3 a6 call7 arg0 m10 self11 arg1 call12 fn14 callkw17 : Val) (kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_Distribution__load_json_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx (fr : Frame), om.importName ctx fr "json" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "pass_none" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (mod1) "loads" (rt4) = .ok a6 rt5) →
    (methodParts (g3) (rt5) = .ok none (rt5)) →
    (isFunction (g3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "read_text" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg1]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt13) = .ok fn14 rt15) →
    (kwNames (k_2) (rt15) = .ok kw16 (rt15)) →
    (methodParts (call7) (rt15) = .ok none (rt15)) →
    (isFunction (call7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (call7) (withSelf (.null) [call12, fn14]) kw16 (rt15) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (callkw17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_Distribution__load_json_wp : w19i_Lib_importlib_metadata___init___py_Distribution__load_json_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_Distribution__load_json_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_code (k_1 : Val) : Code :=
{
  name := "_search_paths"
  qualname := "MetadataPathFinder._search_paths"
  flags := 218103811
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 1
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Find metadata directories in paths heuristically.", k_1]
  names := #["Prepared", "itertools", "chain", "from_iterable", "map", "FastPath"]
  localsplusnames := #["cls", "name", "paths", "prepared"]
  instrs := #[{ op := .MAKE_CELL, arg := 3 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 3 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[3]? = some arg3 →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } → loadGlobal e "Prepared" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt10 rt14 rt15 rt17 rt19 rt21 rt23 rt25 : Rt) (k_1 arg3 g1 arg1 call3 g6 a9 m11 self12 fn13 g16 g18 arg2 call20 call22 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } → loadGlobal e "Prepared" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call3) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "itertools" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "chain" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "from_iterable" (rt8) = .ok (m11, self12) rt10) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt10 with heap := (rt10).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt10).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "map" r = .ok g16 { r with rt := rt17 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "FastPath" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g16) (rt19) = .ok none (rt19)) →
    (isFunction (g16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [g18, arg2]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (fn13) (rt21) = .ok none (rt21)) →
    (isFunction (fn13) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (fn13) (withSelf (call20) []) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (methodParts (m11) (rt23) = .ok none (rt23)) →
    (isFunction (m11) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [call22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_wp : w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_distributions_code (k_1 : Val) : Code :=
{
  name := "distributions"
  qualname := "distributions"
  flags := 83886091
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Get all ``Distribution`` instances in the current environment.\n\n:return: An iterable of ``Distribution`` instances.\n", k_1]
  names := #["Distribution", "discover"]
  localsplusnames := #["kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_distributions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_distributions_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Distribution" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt10 : Rt) (k_1 g1 a4 mp5 arg0 callex9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_distributions_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Distribution" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "discover" (rt2) = .ok a4 rt3) →
    (mkDict (rt3) = .ok mp5 rt6) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp5) : RM Unit) (rt6) = .ok () rt7) →
    (∀ ctx, om.dictMerge ctx (mp5) (arg0) (rt7) = .ok none rt8) →
    ((isExactTuple (k_1) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a4) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a4) (k_1) (mp5) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (callex9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_distributions_wp : w19i_Lib_importlib_metadata___init___py_distributions_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_distributions_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata___init___py_entry_points_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "entry_points"
  qualname := "entry_points"
  flags := 83886091
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return EntryPoint objects for all installed packages.\n\nPass selection parameters (group or name) to filter the\nresult to entry points matching those properties (see\nEntryPoints.select()).\n\n:return: EntryPoints for all installed packages.\n", k_1, k_2]
  names := #["itertools", "chain", "from_iterable", "_unique", "distributions", "EntryPoints", "select"]
  localsplusnames := #["params", "eps"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata___init___py_entry_points_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_entry_points_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "itertools" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt26 rt29 rt30 rt31 rt33 : Rt) (k_1 k_2 g1 a4 m6 self7 fn8 g10 g12 call14 call16 call18 call20 g22 call24 a27 mp28 arg0 callex32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata___init___py_entry_points_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "itertools" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "chain" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "from_iterable" (rt3) = .ok (m6, self7) rt5) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt5) = .ok fn8 rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_unique" r = .ok g10 { r with rt := rt11 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "distributions" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g10) (rt15) = .ok none (rt15)) →
    (isFunction (g10) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (fn8) (rt17) = .ok none (rt17)) →
    (isFunction (fn8) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (fn8) (withSelf (call16) []) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (methodParts (m6) (rt19) = .ok none (rt19)) →
    (isFunction (m6) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "EntryPoints" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [call20]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call24) "select" (rt25) = .ok a27 rt26) →
    (mkDict (rt26) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    (∀ ctx, om.dictMerge ctx (mp28) (arg0) (rt30) = .ok none rt31) →
    ((isExactTuple (k_2) : RM Bool) (rt31) = .ok true (rt31)) →
    ((isFunction (a27) : RM Bool) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.callDict ctx (a27) (k_2) (mp28) (rt31) = .ok callex32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (callex32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata___init___py_entry_points_wp : w19i_Lib_importlib_metadata___init___py_entry_points_spec := by
  unfold w19i_Lib_importlib_metadata___init___py_entry_points_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_metadata__functools_py_passthrough_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "passthrough"
  qualname := "passthrough"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 1
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nWrap the function to always return the first parameter.\n\n>>> passthrough(print)('3')\n3\n'3'\n", k_1, k_2]
  names := #["functools", "wraps"]
  localsplusnames := #["func", "wrapper"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 16 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_metadata__functools_py_passthrough_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata__functools_py_passthrough_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } → loadGlobal e "functools" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 rt13 rt14 rt16 : Rt) (k_1 k_2 arg0 g1 a4 dv5 call7 fn9 fn11 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_metadata__functools_py_passthrough_code k_1 k_2) →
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
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt8) = .ok fn9 rt10) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt10 with heap := (rt10).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn11 rt12) →
    ((setFuncAttrBody 8 (.ref (rt10).heap.size) (fn11) : RM Unit) (rt12) = .ok () rt13) →
    ((setFuncAttrBody 16 (fn9) (fn11) : RM Unit) (rt13) = .ok () rt14) →
    (methodParts (call7) (rt14) = .ok none (rt14)) →
    (isFunction (call7) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (call7) (withSelf (fn11) []) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_metadata__functools_py_passthrough_wp : w19i_Lib_importlib_metadata__functools_py_passthrough_spec := by
  unfold w19i_Lib_importlib_metadata__functools_py_passthrough_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_code : Code :=
{
  name := "joinpath"
  qualname := "CompatibilityFiles.OrphanPath.joinpath"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["CompatibilityFiles", "OrphanPath", "_path"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_EXTEND, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_APPEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "CompatibilityFiles" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt8 rt10 rt12 : Rt) (g1 a4 arg0 a6 arg1 intr9 callex11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "CompatibilityFiles" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "OrphanPath" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_path" ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt3).heap.size) (a6) (rt5) = .ok () rt7) →
    ((listAppend (.ref (rt3).heap.size) (arg1) : RM Unit) (rt7) = .ok () rt8) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt3).heap.size) (rt8) = .ok intr9 rt10) →
    ((isExactTuple (intr9) : RM Bool) (rt10) = .ok true (rt10)) →
    ((isFunction (a4) : RM Bool) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.callDict ctx (a4) (intr9) (.null) (rt10) = .ok callex11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (callex11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_wp : w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_spec := by
  unfold w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_connection_py_XmlClient_code : Code :=
{
  name := "XmlClient"
  qualname := "XmlClient"
  flags := 15
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (0)]
  names := #["xmlrpc.client", "client", "xmlrpclib", "ConnectionWrapper", "Client", "_xml_dumps", "_xml_loads"]
  localsplusnames := #["args", "kwds"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .IMPORT_FROM, arg := 1 }, { op := .STORE_GLOBAL, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_connection_py_XmlClient_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (mod1 impv3 ev6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_connection_py_XmlClient_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "xmlrpc.client" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "client" (rt2) = .ok impv3 rt4) →
    ((dictSetStr f.globals "xmlrpclib" (impv3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "ConnectionWrapper" r = .error (.exc ev6) { r with rt := rt7 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev6)) (excFinalRt P { f with instrPtr := 8 } (ev6) (rt7))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt12 rt13 rt15 rt17 rt19 rt21 : Rt) (mod1 impv3 g6 g8 arg0 mp10 arg1 callex14 g16 g18 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_connection_py_XmlClient_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx (fr : Frame), om.importName ctx fr "xmlrpc.client" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "client" (rt2) = .ok impv3 rt4) →
    ((dictSetStr f.globals "xmlrpclib" (impv3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "ConnectionWrapper" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "Client" r = .ok g8 { r with rt := rt9 }) →
    (mkDict (rt9) = .ok mp10 rt11) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp10) : RM Unit) (rt11) = .ok () rt12) →
    (∀ ctx, om.dictMerge ctx (mp10) (arg1) (rt12) = .ok none rt13) →
    ((isExactTuple (arg0) : RM Bool) (rt13) = .ok true (rt13)) →
    ((isFunction (g8) : RM Bool) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.callDict ctx (g8) (arg0) (mp10) (rt13) = .ok callex14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_xml_dumps" r = .ok g16 { r with rt := rt17 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_xml_loads" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g6) (rt19) = .ok none (rt19)) →
    (isFunction (g6) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [callex14, g16, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_connection_py_XmlClient_wp : w19i_Lib_multiprocessing_connection_py_XmlClient_spec := by
  unfold w19i_Lib_multiprocessing_connection_py_XmlClient_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_pool_py__PoolCache___init___code : Code :=
{
  name := "__init__"
  qualname := "_PoolCache.__init__"
  flags := 134217743
  argcount := 1
  posonlyargcount := 1
  kwonlyargcount := 1
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.none]
  names := #["notifier", "super", "__init__"]
  localsplusnames := #["self", "notifier", "args", "kwds", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_pool_py__PoolCache___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_pool_py__PoolCache___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "notifier" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt17 : Rt) (cf2 arg1 arg0 g4 dv6 sup8 sa10 arg2 mp12 arg3 callex16 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_pool_py__PoolCache___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "notifier" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (∀ ctx, om.call ctx (g4) (if (8 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (mkDict (rt11) = .ok mp12 rt13) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp12) : RM Unit) (rt13) = .ok () rt14) →
    (∀ ctx, om.dictMerge ctx (mp12) (arg3) (rt14) = .ok none rt15) →
    ((isExactTuple (arg2) : RM Bool) (rt15) = .ok true (rt15)) →
    ((isFunction (sa10) : RM Bool) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.callDict ctx (sa10) (arg2) (mp12) (rt15) = .ok callex16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_pool_py__PoolCache___init___wp : w19i_Lib_multiprocessing_pool_py__PoolCache___init___spec := by
  unfold w19i_Lib_multiprocessing_pool_py__PoolCache___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_pool_py_Pool_Process_code : Code :=
{
  name := "Process"
  qualname := "Pool.Process"
  flags := 134217743
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["Process"]
  localsplusnames := #["ctx", "args", "kwds"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_pool_py_Pool_Process_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_pool_py_Pool_Process_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "Process" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt6 rt8 : Rt) (arg0 a2 arg1 mp3 arg2 callex7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_pool_py_Pool_Process_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "Process" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (mkDict (rt1) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg2) (rt5) = .ok none rt6) →
    ((isExactTuple (arg1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (a2) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (a2) (arg1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (callex7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_pool_py_Pool_Process_wp : w19i_Lib_multiprocessing_pool_py_Pool_Process_spec := by
  unfold w19i_Lib_multiprocessing_pool_py_Pool_Process_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_process_py_BaseProcess_run_code : Code :=
{
  name := "run"
  qualname := "BaseProcess.run"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nMethod to be run in sub-process; can be overridden in sub-class\n"]
  names := #["_target", "_args", "_kwargs"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_process_py_BaseProcess_run_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_process_py_BaseProcess_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_target" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt12 rt14 rt16 : Rt) (arg0 a2 a6 a8 mp9 a13 callex15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_process_py_BaseProcess_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_target" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_target" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_args" (rt5) = .ok a8 rt7) →
    (mkDict (rt7) = .ok mp9 rt10) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp9) : RM Unit) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_kwargs" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.dictMerge ctx (mp9) (a13) (rt12) = .ok none rt14) →
    ((isExactTuple (a8) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a6) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a6) (a8) (mp9) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_process_py_BaseProcess_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_target" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_process_py_BaseProcess_run_wp : w19i_Lib_multiprocessing_process_py_BaseProcess_run_spec := by
  unfold w19i_Lib_multiprocessing_process_py_BaseProcess_run_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_process_py_BaseProcess_close_code : Code :=
{
  name := "close"
  qualname := "BaseProcess.close"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nClose the Process object.\n\nThis method releases resources held by the Process object.  It is\nan error to call this method if the child process is still running.\n", .str "Cannot close a process while it is still running. You should first call join() or terminate()."]
  names := #["_popen", "poll", "ValueError", "close", "_sentinel", "_children", "discard", "_closed"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 96 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DELETE_ATTR, arg := 4 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_process_py_BaseProcess_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_process_py_BaseProcess_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_popen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_process_py_BaseProcess_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_popen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    ((a2 : Val) = Val.none) →
    (∀ ctx, om.setAttr ctx (arg0) "_closed" (.bool true) (rt1) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt13 rt15 : Rt) (arg0 a2 a4 m6 self7 call8 g10 call12 ev14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_process_py_BaseProcess_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_popen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    ((a2 : Val) ≠ Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "_popen" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "poll" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ((call8 : Val) = Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "ValueError" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [.str "Cannot close a process while it is still running. You should first call join() or terminate()."]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call12) (Val.null) (rt13) = .error (.exc ev14) rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev14)) (excFinalRt P { f with instrPtr := 54 } (ev14) (rt15)))

theorem w19i_Lib_multiprocessing_process_py_BaseProcess_close_wp : w19i_Lib_multiprocessing_process_py_BaseProcess_close_spec := by
  unfold w19i_Lib_multiprocessing_process_py_BaseProcess_close_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_code : Code :=
{
  name := "task_done"
  qualname := "JoinableQueue.task_done"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.bool false, .str "task_done() called too many times"]
  names := #["_cond", "_unfinished_tasks", "acquire", "ValueError", "_semlock", "_is_zero", "notify_all"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 65, 49, 66, 17, 5, 194, 17, 11, 66, 34, 9]
}

def w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_cond" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt13 rt17 rt19 rt21 rt23 rt25 rt27 rt29 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m14 self15 call16 g20 call22 ev24 wex26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_cond" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_unfinished_tasks" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "acquire" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [.bool false]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok false rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "ValueError" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [.str "task_done() called too many times"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call22) (Val.null) (rt23) = .error (.exc ev24) rt25) →
    (∀ ctx, (withExceptStartBody om ctx (sm3) (sself4) (ev24) : RM Val) (setExcInfoVal (ev24) (tracebackHere P { f with instrPtr := 66 } (ev24) (rt25))) = .ok wex26 rt27) →
    (∀ ctx, om.isTrue ctx (wex26) (rt27) = .ok true rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 66 } (ev24) (rt25)))) (rt29) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 66 } (ev24) (rt25)))) (rt29)).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_wp : w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_spec := by
  unfold w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_code (k_1 : Val) : Code :=
{
  name := "format"
  qualname := "ShareableList.format"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 1
  nfreevars := 0
  stacksize := 6
  consts := #[.str "The struct packing format used by all currently stored items.", k_1]
  names := #["join", "range", "_list_len"]
  localsplusnames := #["self"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.str "") "join" ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt10 rt11 rt14 rt16 rt18 : Rt) (k_1 arg0 m2 self3 fn4 g7 dv9 a12 call13 call15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.str "") "join" ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok (m2, self3) rt1) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn4 rt5) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn4) : RM Unit) (rt5) = .ok () rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "range" r = .ok g7 { r with rt := rt8 }) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt8) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (∀ ctx, om.getAttr ctx (dv9) "_list_len" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (fn4) (rt14) = .ok none (rt14)) →
    (isFunction (fn4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (fn4) (withSelf (call13) []) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m2) (rt16) = .ok none (rt16)) →
    (isFunction (m2) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_wp : w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_spec := by
  unfold w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_code (k_1 : Val) : Code :=
{
  name := "count"
  qualname := "ShareableList.count"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 1
  nfreevars := 0
  stacksize := 4
  consts := #[.str "L.count(value) -> integer -- return number of occurrences of value.", k_1]
  names := #["sum"]
  localsplusnames := #["self", "value"]
  instrs := #[{ op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } → loadGlobal e "sum" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (k_1 arg1 g1 fn3 arg0 call6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } → loadGlobal e "sum" r = .ok g1 { r with rt := rt2 }) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (fn3) (rt5) = .ok none (rt5)) →
    (isFunction (fn3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg0) []) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_wp : w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_spec := by
  unfold w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_sharedctypes_py_Value_code (k_3 : Val) (k_4 : Val) : Code :=
{
  name := "Value"
  qualname := "Value"
  flags := 67108871
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 2
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\nReturn a synchronization wrapper for a Value\n", .str "acquire", .str "%r has no method 'acquire'", k_3, k_4]
  names := #["RawValue", "get_context", "RLock", "hasattr", "AttributeError", "synchronized"]
  localsplusnames := #["typecode_or_type", "lock", "ctx", "args", "obj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_sharedctypes_py_Value_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_sharedctypes_py_Value_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RawValue" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 : Rt) (k_3 k_4 g1 arg0 arg3 intr4 callex6 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_sharedctypes_py_Value_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RawValue" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt2).heap.size) (arg3) ({ rt2 with heap := (rt2).heap.push (.list ([arg0] : List Val).toArray) }) = .ok () rt3) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt2).heap.size) (rt3) = .ok intr4 rt5) →
    ((isExactTuple (intr4) : RM Bool) (rt5) = .ok true (rt5)) →
    ((isFunction (g1) : RM Bool) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.callDict ctx (g1) (intr4) (.null) (rt5) = .ok callex6 rt7) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (((((if pyIs (rt7) (arg1) (.bool false) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (callex6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt20 : Rt) (k_3 k_4 g1 arg0 arg3 intr4 callex6 arg1 g10 call12 g16 arg2 callkw19 : Val) (kw18 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_sharedctypes_py_Value_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RawValue" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt2).heap.size) (arg3) ({ rt2 with heap := (rt2).heap.push (.list ([arg0] : List Val).toArray) }) = .ok () rt3) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt2).heap.size) (rt3) = .ok intr4 rt5) →
    ((isExactTuple (intr4) : RM Bool) (rt5) = .ok true (rt5)) →
    ((isFunction (g1) : RM Bool) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.callDict ctx (g1) (intr4) (.null) (rt5) = .ok callex6 rt7) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (((((if pyIs (rt7) (arg1) (.bool false) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.contains ctx (k_4) (arg1) (rt7) = .ok false rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "hasattr" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [arg1, .str "acquire"]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "synchronized" r = .ok g16 { r with rt := rt17 }) →
    (kwNames (k_3) (rt17) = .ok kw18 (rt17)) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [callex6, arg1, arg2]) kw18 (rt17) = .ok callkw19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (callkw19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_sharedctypes_py_Value_wp : w19i_Lib_multiprocessing_sharedctypes_py_Value_spec := by
  unfold w19i_Lib_multiprocessing_sharedctypes_py_Value_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_spawn_py_freeze_support_code (k_1 : Val) (k_4 : Val) : Code :=
{
  name := "freeze_support"
  qualname := "freeze_support"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nRun code for process object if this in not the main process\n", k_1, .str "=", .str "None", k_4]
  names := #["is_forking", "sys", "argv", "split", "int", "spawn_main", "exit"]
  localsplusnames := #["kwds", "arg", "name", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 114 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 3 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_spawn_py_freeze_support_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_spawn_py_freeze_support_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "is_forking" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt15 rt16 rt19 rt22 rt23 rt25 rt27 rt28 rt29 rt31 rt33 rt34 rt37 : Rt) (k_1 k_4 g1 g3 a6 call7 mp11 g14 a17 res18 it20 idx21 g24 mp26 callex30 g32 a35 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_spawn_py_freeze_support_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "is_forking" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "argv" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "sys" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "argv" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.binaryOp ctx 26 (a17) (k_1) (rt16) = .ok res18 rt19) →
    (∀ e c, (getIterStack e c (res18) : RM (List Val)) (rt19) = .ok [it20, idx21] rt22) →
    (∀ e, (virtualNext e (it20) (idx21) : RM (Option (Val × Val))) (rt22) = .ok none rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "spawn_main" r = .ok g24 { r with rt := rt25 }) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (∀ ctx, om.dictMerge ctx (mp26) (mp11) (rt28) = .ok none rt29) →
    ((isExactTuple (k_4) : RM Bool) (rt29) = .ok true (rt29)) →
    ((isFunction (g24) : RM Bool) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.callDict ctx (g24) (k_4) (mp26) (rt29) = .ok callex30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "sys" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (g32) "exit" (rt33) = .ok a35 rt34) →
    (methodParts (a35) (rt34) = .ok none (rt34)) →
    (isFunction (a35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (a35) (withSelf (.null) []) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 : Rt) (k_1 k_4 g1 g3 a6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_spawn_py_freeze_support_code k_1 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "is_forking" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "argv" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_spawn_py_freeze_support_wp : w19i_Lib_multiprocessing_spawn_py_freeze_support_spec := by
  unfold w19i_Lib_multiprocessing_spawn_py_freeze_support_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_spawn_py_get_command_line_code (k_6 : Val) : Code :=
{
  name := "get_command_line"
  qualname := "get_command_line"
  flags := 67108875
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nReturns prefix of command line used for spawning a child process\n", .str "frozen", .str "--multiprocessing-fork", .str "%s=%r", .str "from multiprocessing.spawn import spawn_main; spawn_main(%s)", .str ", ", k_6, .str "-c"]
  names := #["getattr", "sys", "executable", "items", "join", "util", "_args_from_interpreter_flags", "get_executable"]
  localsplusnames := #["kwds", "item", "prog", "opts", "exe"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[187, 20, 66, 57, 6]
}

def w19i_Lib_multiprocessing_spawn_py_get_command_line_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_spawn_py_get_command_line_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt17 rt20 rt21 rt23 : Rt) (k_6 g1 g3 call5 g9 a12 arg0 m14 self15 call16 arg1 it18 idx19 res22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_spawn_py_get_command_line_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [g3, .str "frozen", .bool false]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "sys" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "executable" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ rt11 with heap := (rt11).heap.push (.list ([a12, .str "--multiprocessing-fork"] : List Val).toArray) }) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call16) : RM (List Val)) ({ rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) }) = .ok [it18, idx19] rt20) →
    (∀ e, (virtualNext e (it18) (idx19) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt11).heap.size) (.ref (rt17).heap.size) (rt21) = .ok res22 rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (res22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt17 rt20 rt23 rt25 rt26 rt27 rt29 : Rt) (k_6 g1 g3 call5 g9 a12 arg0 m14 self15 call16 arg1 it18 idx19 item21 idx22 res24 res28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_spawn_py_get_command_line_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [g3, .str "frozen", .bool false]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "sys" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "executable" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ rt11 with heap := (rt11).heap.push (.list ([a12, .str "--multiprocessing-fork"] : List Val).toArray) }) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call16) : RM (List Val)) ({ rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) }) = .ok [it18, idx19] rt20) →
    (∀ e, (virtualNext e (it18) (idx19) : RM (Option (Val × Val))) (rt20) = .ok (some (item21, idx22)) rt23) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 6 (.str "%s=%r") (item21) (rt23) = .ok res24 rt25) →
    ((listAppend (.ref (rt17).heap.size) (res24) : RM Unit) (rt25) = .ok () rt26) →
    ((rt26).pendingExc = .null) →
    (∀ e, (virtualNext e (it18) (idx22) : RM (Option (Val × Val))) (rt26) = .ok none rt27) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt11).heap.size) (.ref (rt17).heap.size) (rt27) = .ok res28 rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (res28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_spawn_py_get_command_line_wp : w19i_Lib_multiprocessing_spawn_py_get_command_line_spec := by
  unfold w19i_Lib_multiprocessing_spawn_py_get_command_line_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_util_py_sub_debug_code : Code :=
{
  name := "sub_debug"
  qualname := "sub_debug"
  flags := 7
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "stacklevel"]
  names := #["_logger", "log", "SUBDEBUG"]
  localsplusnames := #["msg", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BUILD_MAP, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_util_py_sub_debug_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_sub_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt18 : Rt) (g1 g5 a8 g9 arg0 arg1 intr12 mp14 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_sub_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_logger" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "log" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "SUBDEBUG" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (arg1) ({ rt10 with heap := (rt10).heap.push (.list ([g9, arg0] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt11) = .ok intr12 rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "stacklevel"), (Val.int 2)]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    ((isExactTuple (intr12) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (a8) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (a8) (intr12) (mp14) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_sub_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_util_py_sub_debug_wp : w19i_Lib_multiprocessing_util_py_sub_debug_spec := by
  unfold w19i_Lib_multiprocessing_util_py_sub_debug_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_util_py_debug_code : Code :=
{
  name := "debug"
  qualname := "debug"
  flags := 7
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "stacklevel"]
  names := #["_logger", "log", "DEBUG"]
  localsplusnames := #["msg", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BUILD_MAP, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_util_py_debug_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt18 : Rt) (g1 g5 a8 g9 arg0 arg1 intr12 mp14 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_logger" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "log" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "DEBUG" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (arg1) ({ rt10 with heap := (rt10).heap.push (.list ([g9, arg0] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt11) = .ok intr12 rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "stacklevel"), (Val.int 2)]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    ((isExactTuple (intr12) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (a8) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (a8) (intr12) (mp14) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_util_py_debug_wp : w19i_Lib_multiprocessing_util_py_debug_spec := by
  unfold w19i_Lib_multiprocessing_util_py_debug_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_util_py_info_code : Code :=
{
  name := "info"
  qualname := "info"
  flags := 7
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "stacklevel"]
  names := #["_logger", "log", "INFO"]
  localsplusnames := #["msg", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BUILD_MAP, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_util_py_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt18 : Rt) (g1 g5 a8 g9 arg0 arg1 intr12 mp14 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_logger" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "log" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "INFO" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (arg1) ({ rt10 with heap := (rt10).heap.push (.list ([g9, arg0] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt11) = .ok intr12 rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "stacklevel"), (Val.int 2)]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    ((isExactTuple (intr12) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (a8) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (a8) (intr12) (mp14) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_util_py_info_wp : w19i_Lib_multiprocessing_util_py_info_spec := by
  unfold w19i_Lib_multiprocessing_util_py_info_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_util_py_warn_code : Code :=
{
  name := "warn"
  qualname := "warn"
  flags := 7
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "stacklevel"]
  names := #["_logger", "log", "WARNING"]
  localsplusnames := #["msg", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BUILD_MAP, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_util_py_warn_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_warn_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt18 : Rt) (g1 g5 a8 g9 arg0 arg1 intr12 mp14 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_warn_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_logger" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "log" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "WARNING" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (arg1) ({ rt10 with heap := (rt10).heap.push (.list ([g9, arg0] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt11) = .ok intr12 rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "stacklevel"), (Val.int 2)]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    ((isExactTuple (intr12) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (a8) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (a8) (intr12) (mp14) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_warn_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_util_py_warn_wp : w19i_Lib_multiprocessing_util_py_warn_spec := by
  unfold w19i_Lib_multiprocessing_util_py_warn_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_util_py_sub_warning_code : Code :=
{
  name := "sub_warning"
  qualname := "sub_warning"
  flags := 7
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "stacklevel"]
  names := #["_logger", "log", "SUBWARNING"]
  localsplusnames := #["msg", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BUILD_MAP, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_util_py_sub_warning_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_sub_warning_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt18 : Rt) (g1 g5 a8 g9 arg0 arg1 intr12 mp14 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_sub_warning_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_logger" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "log" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "SUBWARNING" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (arg1) ({ rt10 with heap := (rt10).heap.push (.list ([g9, arg0] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt11) = .ok intr12 rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "stacklevel"), (Val.int 2)]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    ((isExactTuple (intr12) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (a8) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (a8) (intr12) (mp14) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_sub_warning_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_util_py_sub_warning_wp : w19i_Lib_multiprocessing_util_py_sub_warning_spec := by
  unfold w19i_Lib_multiprocessing_util_py_sub_warning_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19i_Lib_multiprocessing_util_py_get_temp_dir_code (k_1 : Val) (k_3 : Val) : Code :=
{
  name := "get_temp_dir"
  qualname := "get_temp_dir"
  flags := 3
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "tempdir", k_1, .str "created temp directory %s", k_3, .int (-100)]
  names := #["process", "current_process", "_config", "get", "shutil", "tempfile", "_get_base_temp_dir", "mkdtemp", "_TMPPYMP_PREFIX", "info", "Finalize", "_remove_temp_dir", "rmtree"]
  localsplusnames := #["tempdir", "shutil", "tempfile", "base_tempdir"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 120 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 18 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 22 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19i_Lib_multiprocessing_util_py_get_temp_dir_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_get_temp_dir_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "process" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt13 : Rt) (k_1 k_3 g1 a4 call5 a8 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19i_Lib_multiprocessing_util_py_get_temp_dir_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "process" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "current_process" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call5) "_config" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "get" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "tempdir"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    ((call12 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w19i_Lib_multiprocessing_util_py_get_temp_dir_wp : w19i_Lib_multiprocessing_util_py_get_temp_dir_spec := by
  unfold w19i_Lib_multiprocessing_util_py_get_temp_dir_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def entries : List Entry := [
  { id := "bytecode-wp-w19i-Lib-fileinput-py-hook-encoded"
    pyFile := "Lib/fileinput.py"
    pyFns := ["hook_encoded"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=29bafc3cb478ba22)."
    source := "Lib/fileinput.py:hook_encoded"
    status := .proven
    prop := ``w19i_Lib_fileinput_py_hook_encoded_spec
    thm := some ``w19i_Lib_fileinput_py_hook_encoded_wp },
  { id := "bytecode-wp-w19i-Lib-http-cookies-py--has-control-character"
    pyFile := "Lib/http/cookies.py"
    pyFns := ["_has_control_character"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=9898f53a874776d8)."
    source := "Lib/http/cookies.py:_has_control_character"
    status := .proven
    prop := ``w19i_Lib_http_cookies_py__has_control_character_spec
    thm := some ``w19i_Lib_http_cookies_py__has_control_character_wp },
  { id := "bytecode-wp-w19i-Lib-importlib--bootstrap-external-py--path-join"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["_path_join"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=ea389a8cca2d5fd8)."
    source := "Lib/importlib/_bootstrap_external.py:_path_join"
    status := .proven
    prop := ``w19i_Lib_importlib__bootstrap_external_py__path_join_spec
    thm := some ``w19i_Lib_importlib__bootstrap_external_py__path_join_wp },
  { id := "bytecode-wp-w19i-Lib-importlib--bootstrap-external-py-PathFinder-find-distributions"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["PathFinder.find_distributions"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=6efeabc191a117a2)."
    source := "Lib/importlib/_bootstrap_external.py:PathFinder.find_distributions"
    status := .proven
    prop := ``w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_spec
    thm := some ``w19i_Lib_importlib__bootstrap_external_py_PathFinder_find_distributions_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-EntryPoint-matches"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoint.matches"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=636c92a73d221df6)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoint.matches"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_EntryPoint_matches_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-EntryPoints-select"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoints.select"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=88afac3250d84690)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoints.select"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_EntryPoints_select_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_EntryPoints_select_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-EntryPoints--from-text-for"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoints._from_text_for"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a3a8660bdcf8f2d4)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoints._from_text_for"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_EntryPoints__from_text_for_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-Distribution--load-json"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["Distribution._load_json"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1e2cf3a6ff671ed4)."
    source := "Lib/importlib/metadata/__init__.py:Distribution._load_json"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_Distribution__load_json_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_Distribution__load_json_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-MetadataPathFinder--search-paths"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["MetadataPathFinder._search_paths"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=858ea9d996239240)."
    source := "Lib/importlib/metadata/__init__.py:MetadataPathFinder._search_paths"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_MetadataPathFinder__search_paths_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-distributions"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["distributions"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7932caf4fa2712ab)."
    source := "Lib/importlib/metadata/__init__.py:distributions"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_distributions_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_distributions_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata---init---py-entry-points"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["entry_points"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f57387f055cc8982)."
    source := "Lib/importlib/metadata/__init__.py:entry_points"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata___init___py_entry_points_spec
    thm := some ``w19i_Lib_importlib_metadata___init___py_entry_points_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-metadata--functools-py-passthrough"
    pyFile := "Lib/importlib/metadata/_functools.py"
    pyFns := ["passthrough"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a0465f74095b3c8e)."
    source := "Lib/importlib/metadata/_functools.py:passthrough"
    status := .proven
    prop := ``w19i_Lib_importlib_metadata__functools_py_passthrough_spec
    thm := some ``w19i_Lib_importlib_metadata__functools_py_passthrough_wp },
  { id := "bytecode-wp-w19i-Lib-importlib-resources--adapters-py-CompatibilityFiles-OrphanPath-joinpath"
    pyFile := "Lib/importlib/resources/_adapters.py"
    pyFns := ["CompatibilityFiles.OrphanPath.joinpath"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=349e16475c7da269)."
    source := "Lib/importlib/resources/_adapters.py:CompatibilityFiles.OrphanPath.joinpath"
    status := .proven
    prop := ``w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_spec
    thm := some ``w19i_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath_joinpath_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-connection-py-XmlClient"
    pyFile := "Lib/multiprocessing/connection.py"
    pyFns := ["XmlClient"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=d9dd23e1e071c8a2)."
    source := "Lib/multiprocessing/connection.py:XmlClient"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_connection_py_XmlClient_spec
    thm := some ``w19i_Lib_multiprocessing_connection_py_XmlClient_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-pool-py--PoolCache---init--"
    pyFile := "Lib/multiprocessing/pool.py"
    pyFns := ["_PoolCache.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=2b36a3a3d1967a8c)."
    source := "Lib/multiprocessing/pool.py:_PoolCache.__init__"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_pool_py__PoolCache___init___spec
    thm := some ``w19i_Lib_multiprocessing_pool_py__PoolCache___init___wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-pool-py-Pool-Process"
    pyFile := "Lib/multiprocessing/pool.py"
    pyFns := ["Pool.Process"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c7a18fc963094020)."
    source := "Lib/multiprocessing/pool.py:Pool.Process"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_pool_py_Pool_Process_spec
    thm := some ``w19i_Lib_multiprocessing_pool_py_Pool_Process_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-process-py-BaseProcess-run"
    pyFile := "Lib/multiprocessing/process.py"
    pyFns := ["BaseProcess.run"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=8eba2982fe40cf0b)."
    source := "Lib/multiprocessing/process.py:BaseProcess.run"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_process_py_BaseProcess_run_spec
    thm := some ``w19i_Lib_multiprocessing_process_py_BaseProcess_run_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-process-py-BaseProcess-close"
    pyFile := "Lib/multiprocessing/process.py"
    pyFns := ["BaseProcess.close"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 3 paths, sha256=1c19fe0e5a199586)."
    source := "Lib/multiprocessing/process.py:BaseProcess.close"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_process_py_BaseProcess_close_spec
    thm := some ``w19i_Lib_multiprocessing_process_py_BaseProcess_close_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-queues-py-JoinableQueue-task-done"
    pyFile := "Lib/multiprocessing/queues.py"
    pyFns := ["JoinableQueue.task_done"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=e561f18ea2540212)."
    source := "Lib/multiprocessing/queues.py:JoinableQueue.task_done"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_spec
    thm := some ``w19i_Lib_multiprocessing_queues_py_JoinableQueue_task_done_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-shared-memory-py-ShareableList-format"
    pyFile := "Lib/multiprocessing/shared_memory.py"
    pyFns := ["ShareableList.format"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3d34913a7bcae8a2)."
    source := "Lib/multiprocessing/shared_memory.py:ShareableList.format"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_spec
    thm := some ``w19i_Lib_multiprocessing_shared_memory_py_ShareableList_format_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-shared-memory-py-ShareableList-count"
    pyFile := "Lib/multiprocessing/shared_memory.py"
    pyFns := ["ShareableList.count"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=88afac3250d84690)."
    source := "Lib/multiprocessing/shared_memory.py:ShareableList.count"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_spec
    thm := some ``w19i_Lib_multiprocessing_shared_memory_py_ShareableList_count_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-sharedctypes-py-Value"
    pyFile := "Lib/multiprocessing/sharedctypes.py"
    pyFns := ["Value"]
    statement := "Certified bytecode WP with E37 blind external spec (12/12 non-trivial mutants killed, 3 paths, sha256=021ea734b36985cf)."
    source := "Lib/multiprocessing/sharedctypes.py:Value"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_sharedctypes_py_Value_spec
    thm := some ``w19i_Lib_multiprocessing_sharedctypes_py_Value_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-spawn-py-freeze-support"
    pyFile := "Lib/multiprocessing/spawn.py"
    pyFns := ["freeze_support"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 3 paths, sha256=9bb76ea2574d4b79)."
    source := "Lib/multiprocessing/spawn.py:freeze_support"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_spawn_py_freeze_support_spec
    thm := some ``w19i_Lib_multiprocessing_spawn_py_freeze_support_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-spawn-py-get-command-line"
    pyFile := "Lib/multiprocessing/spawn.py"
    pyFns := ["get_command_line"]
    statement := "Certified bytecode WP with E37 blind external spec (10/15 non-trivial mutants killed, 3 paths, sha256=81f1c6a140829123)."
    source := "Lib/multiprocessing/spawn.py:get_command_line"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_spawn_py_get_command_line_spec
    thm := some ``w19i_Lib_multiprocessing_spawn_py_get_command_line_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-util-py-sub-debug"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["sub_debug"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=b2ee455ba5c320e4)."
    source := "Lib/multiprocessing/util.py:sub_debug"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_util_py_sub_debug_spec
    thm := some ``w19i_Lib_multiprocessing_util_py_sub_debug_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-util-py-debug"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["debug"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=b2ee455ba5c320e4)."
    source := "Lib/multiprocessing/util.py:debug"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_util_py_debug_spec
    thm := some ``w19i_Lib_multiprocessing_util_py_debug_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-util-py-info"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["info"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=b2ee455ba5c320e4)."
    source := "Lib/multiprocessing/util.py:info"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_util_py_info_spec
    thm := some ``w19i_Lib_multiprocessing_util_py_info_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-util-py-warn"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["warn"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=b2ee455ba5c320e4)."
    source := "Lib/multiprocessing/util.py:warn"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_util_py_warn_spec
    thm := some ``w19i_Lib_multiprocessing_util_py_warn_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-util-py-sub-warning"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["sub_warning"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=b2ee455ba5c320e4)."
    source := "Lib/multiprocessing/util.py:sub_warning"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_util_py_sub_warning_spec
    thm := some ``w19i_Lib_multiprocessing_util_py_sub_warning_wp },
  { id := "bytecode-wp-w19i-Lib-multiprocessing-util-py-get-temp-dir"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["get_temp_dir"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 2 paths, sha256=e902b8a29fbb044f)."
    source := "Lib/multiprocessing/util.py:get_temp_dir"
    status := .proven
    prop := ``w19i_Lib_multiprocessing_util_py_get_temp_dir_spec
    thm := some ``w19i_Lib_multiprocessing_util_py_get_temp_dir_wp }
]

end PyLean.Bytecode.Wave19i
