import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTacticExt

/-!
Wave 20 (Wave20n): 15 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp_v3` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave20n

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_code : Code :=
{
  name := "symmetric_difference_update"
  qualname := "WeakSet.symmetric_difference_update"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["__ixor__"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "__ixor__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "__ixor__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_wp : w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_spec := by
  unfold w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib__weakrefset_py_WeakSet_union_code (k_0 : Val) : Code :=
{
  name := "union"
  qualname := "WeakSet.union"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[k_0]
  names := #["__class__"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib__weakrefset_py_WeakSet_union_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib__weakrefset_py_WeakSet_union_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 : Rt) (k_0 arg0 m2 self3 fn4 arg1 call6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib__weakrefset_py_WeakSet_union_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt1) = .ok fn4 rt5) →
    (methodParts (fn4) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok none ({ rt5 with heap := (rt5).heap.push (.tuple ([arg0, arg1] : List Val).toArray) })) →
    (isFunction (fn4) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok false ({ rt5 with heap := (rt5).heap.push (.tuple ([arg0, arg1] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (fn4) (withSelf (.ref (rt5).heap.size) []) [] ({ rt5 with heap := (rt5).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (m2) (rt7) = .ok none (rt7)) →
    (isFunction (m2) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w20n_Lib__weakrefset_py_WeakSet_union_wp : w20n_Lib__weakrefset_py_WeakSet_union_spec := by
  unfold w20n_Lib__weakrefset_py_WeakSet_union_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_code (k_1 : Val) : Code :=
{
  name := "create_future"
  qualname := "BaseEventLoop.create_future"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Create a Future object attached to the loop.", k_1]
  names := #["futures", "Future"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "futures" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (k_1 g1 a4 arg0 callkw6 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "Future" (rt2) = .ok a4 rt3) →
    (kwNames (k_1) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (callkw6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_wp : w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_spec := by
  unfold w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_code : Code :=
{
  name := "time"
  qualname := "BaseEventLoop.time"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Return the time according to the event loop's clock.\n\nThis is a float expressed in seconds since an epoch, but the\nepoch, precision, accuracy and drift are unspecified and may\ndiffer per event loop.\n"]
  names := #["time", "monotonic"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "time" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "time" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "monotonic" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_wp : w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_spec := by
  unfold w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_code : Code :=
{
  name := "_add_callback_signalsafe"
  qualname := "BaseEventLoop._add_callback_signalsafe"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Like _add_callback() but called from a signal handler."]
  names := #["_add_callback", "_write_to_self"]
  localsplusnames := #["self", "handle"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_add_callback" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 arg1 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_add_callback" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_to_self" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_wp : w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_spec := by
  unfold w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_code : Code :=
{
  name := "set_protocol"
  qualname := "BaseSubprocessTransport.set_protocol"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_protocol"]
  localsplusnames := #["self", "protocol"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_wp : w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_spec := by
  unfold w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_asyncio_events_py_TimerHandle___hash___code : Code :=
{
  name := "__hash__"
  qualname := "TimerHandle.__hash__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["hash", "_when"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_asyncio_events_py_TimerHandle___hash___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_events_py_TimerHandle___hash___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hash" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_asyncio_events_py_TimerHandle___hash___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hash" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_when" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w20n_Lib_asyncio_events_py_TimerHandle___hash___wp : w20n_Lib_asyncio_events_py_TimerHandle___hash___spec := by
  unfold w20n_Lib_asyncio_events_py_TimerHandle___hash___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_bdb_py_Bdb_set_step_code (k_2 : Val) : Code :=
{
  name := "set_step"
  qualname := "Bdb.set_step"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Stop after one line of code.", .str "f_lineno", k_2]
  names := #["_set_stopinfo", "enterframe", "getattr"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_bdb_py_Bdb_set_step_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_bdb_py_Bdb_set_step_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_stopinfo" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt8 rt11 rt14 : Rt) (k_2 arg0 m2 self3 a5 g6 a9 call10 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_bdb_py_Bdb_set_step_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_stopinfo" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "enterframe" (rt1) = .ok a5 rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "getattr" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (arg0) "enterframe" (rt7) = .ok a9 rt8) →
    (methodParts (g6) (rt8) = .ok none (rt8)) →
    (isFunction (g6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [a9, .str "f_lineno", .none]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (kwNames (k_2) (rt11) = .ok kw12 (rt11)) →
    (methodParts (m2) (rt11) = .ok none (rt11)) →
    (isFunction (m2) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.none, .none, a5, call10]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w20n_Lib_bdb_py_Bdb_set_step_wp : w20n_Lib_bdb_py_Bdb_set_step_spec := by
  unfold w20n_Lib_bdb_py_Bdb_set_step_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_doctest_py_DocTest___init___code : Code :=
{
  name := "__init__"
  qualname := "DocTest.__init__"
  flags := 201326595
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nCreate a new DocTest containing the given examples.  The\nDocTest's globals are initialized with a copy of `globs`.\n", .str "DocTest no longer accepts str; use DocTestParser instead"]
  names := #["isinstance", "str", "examples", "docstring", "copy", "globs", "name", "filename", "lineno"]
  localsplusnames := #["self", "examples", "globs", "name", "filename", "lineno", "docstring"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 96 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_doctest_py_DocTest___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_doctest_py_DocTest___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg1 g3 call5 call9 ev11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_doctest_py_DocTest___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (methodParts (.cls "AssertionError") (rt8) = .ok none (rt8)) →
    (isFunction (.cls "AssertionError") (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (.cls "AssertionError") (withSelf (.str "DocTest no longer accepts str; use DocTestParser instead") []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 30 } (ev11) (rt12))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt15 rt16 rt17 rt18 rt19 : Rt) (g1 arg1 g3 call5 arg0 arg6 arg2 m12 self13 call14 arg3 arg4 arg5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_doctest_py_DocTest___init___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "examples" (arg1) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "docstring" (arg6) (rt9) = .ok () rt10) →
    (∀ ctx, om.getMethod ctx (arg2) "copy" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "globs" (call14) (rt15) = .ok () rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg3) (rt16) = .ok () rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "filename" (arg4) (rt17) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "lineno" (arg5) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w20n_Lib_doctest_py_DocTest___init___wp : w20n_Lib_doctest_py_DocTest___init___spec := by
  unfold w20n_Lib_doctest_py_DocTest___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_http_client_py_HTTPConnection_request_code : Code :=
{
  name := "request"
  qualname := "HTTPConnection.request"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Send a complete request to the server."]
  names := #["_send_request"]
  localsplusnames := #["self", "method", "url", "body", "headers", "encode_chunked"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_http_client_py_HTTPConnection_request_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_http_client_py_HTTPConnection_request_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_send_request" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 arg4 arg5 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_http_client_py_HTTPConnection_request_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "_send_request" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, arg3, arg4, arg5]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w20n_Lib_http_client_py_HTTPConnection_request_wp : w20n_Lib_http_client_py_HTTPConnection_request_spec := by
  unfold w20n_Lib_http_client_py_HTTPConnection_request_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_code (k_1 : Val) : Code :=
{
  name := "_resolve"
  qualname := "NamespaceReader._resolve"
  flags := 218103811
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nGiven an item from a namespace path, resolve it to a Traversable.\n\npath_str might be a directory on the filesystem or a path to a\nzipfile plus the path within the zipfile, e.g. ``/foo/bar`` or\n``/foo/baz.zip/inner_dir`` or ``foo\\baz.zip\\inner_dir\\sub``.\n\npath_str might also be a sentinel used by editable packages to\ntrigger other behaviors (see python/importlib_resources#311).\nIn that case, return None.\n", k_1]
  names := #["_candidate_paths", "next"]
  localsplusnames := #["cls", "path_str", "dirs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_1 fn1 arg0 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_candidate_paths" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 : Rt) (k_1 fn1 arg0 m4 self5 arg1 call6 call8 g10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_candidate_paths" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (fn1) (rt7) = .ok none (rt7)) →
    (isFunction (fn1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (fn1) (withSelf (call6) []) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "next" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [call8, .none]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_wp : w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_spec := by
  unfold w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_http_cookies_py_SimpleCookie_value_encode_code : Code :=
{
  name := "value_encode"
  qualname := "SimpleCookie.value_encode"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["str", "_quote"]
  localsplusnames := #["self", "val", "strval"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_http_cookies_py_SimpleCookie_value_encode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_http_cookies_py_SimpleCookie_value_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "str" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg1 call3 g5 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_http_cookies_py_SimpleCookie_value_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "str" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_quote" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call3]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.ref (rt8).heap.size) { { rt8 with heap := (rt8).heap.push (.tuple ([call3, call7] : List Val).toArray) } with pyRecursionRemaining := ({ rt8 with heap := (rt8).heap.push (.tuple ([call3, call7] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w20n_Lib_http_cookies_py_SimpleCookie_value_encode_wp : w20n_Lib_http_cookies_py_SimpleCookie_value_encode_spec := by
  unfold w20n_Lib_http_cookies_py_SimpleCookie_value_encode_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_pdb_py_Pdb_help_exec_code : Code :=
{
  name := "help_exec"
  qualname := "Pdb.help_exec"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "(!) statement\n\nExecute the (one-line) statement in the context of the current\nstack frame.  The exclamation point can be omitted unless the\nfirst word of the statement resembles a debugger command, e.g.:\n(Pdb) ! n=42\n(Pdb)\n\nTo assign to a global variable you must always prefix the command with\na 'global' command, e.g.:\n(Pdb) global list_options; list_options = ['-l']\n(Pdb)\n"]
  names := #["message", "help_exec", "__doc__", "strip"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_pdb_py_Pdb_help_exec_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_pdb_py_Pdb_help_exec_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "message" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt9 rt10 rt14 rt16 : Rt) (arg0 m2 self3 a5 a7 m11 self12 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_pdb_py_Pdb_help_exec_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "message" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "help_exec" (rt1) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (a5) "__doc__" (rt4) = .ok a7 rt6) →
    (∀ ctx, om.isTrue ctx (a7) (rt6) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (a7) "strip" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m2) (rt14) = .ok none (rt14)) →
    (isFunction (m2) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt9 rt10 rt14 rt16 : Rt) (arg0 m2 self3 a5 a7 m11 self12 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_pdb_py_Pdb_help_exec_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "message" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "help_exec" (rt1) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (a5) "__doc__" (rt4) = .ok a7 rt6) →
    (∀ ctx, om.isTrue ctx (a7) (rt6) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (.str "") "strip" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m2) (rt14) = .ok none (rt14)) →
    (isFunction (m2) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w20n_Lib_pdb_py_Pdb_help_exec_wp : w20n_Lib_pdb_py_Pdb_help_exec_spec := by
  unfold w20n_Lib_pdb_py_Pdb_help_exec_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_typing_py_overload_code : Code :=
{
  name := "overload"
  qualname := "overload"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Decorator for overloaded functions/methods.\n\nIn a non-stub file, place two or more stub definitions for the same\nfunction in a row, each decorated with @overload, followed\nby an implementation.  The implementation should *not*\nbe decorated with @overload::\n\n    @overload\n    def utf8(value: None) -> None: ...\n    @overload\n    def utf8(value: bytes) -> bytes: ...\n    @overload\n    def utf8(value: str) -> bytes: ...\n    def utf8(value):\n        ...  # implementation goes here\n\nIn a stub file or in an abstract method (for example, in a Protocol definition),\nthe implementation may be omitted::\n\n    @overload\n    def utf8(value: None) -> None: ...\n    @overload\n    def utf8(value: bytes) -> bytes: ...\n    @overload\n    def utf8(value: str) -> bytes: ...\n\nThe overloads for a function can be retrieved at runtime using the\nget_overloads() function.\n", .str "__func__"]
  names := #["getattr", "_overload_registry", "__module__", "__qualname__", "__code__", "co_firstlineno", "AttributeError", "_overload_dummy"]
  localsplusnames := #["func", "f"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[144, 63, 65, 21, 0, 193, 21, 11, 65, 40, 3, 193, 39, 1, 65, 40, 3]
}

def w20n_Lib_typing_py_overload_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_typing_py_overload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt19 rt21 : Rt) (g1 arg0 call3 g5 a8 res9 a12 res13 a16 a18 g20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_typing_py_overload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "__func__", arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_overload_registry" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (call3) "__module__" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.binaryOp ctx 26 (g5) (a8) (rt7) = .ok res9 rt10) →
    (∀ ctx, om.getAttr ctx (call3) "__qualname__" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (res9) (a12) (rt11) = .ok res13 rt14) →
    (∀ ctx, om.getAttr ctx (call3) "__code__" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (a16) "co_firstlineno" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.setItem ctx (res13) (a18) (arg0) (rt17) = .ok () rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "_overload_dummy" r = .ok g20 { r with rt := rt21 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (g20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w20n_Lib_typing_py_overload_wp : w20n_Lib_typing_py_overload_spec := by
  unfold w20n_Lib_typing_py_overload_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w20n_Lib_unittest_mock_py_MagicMixin___init___code : Code :=
{
  name := "__init__"
  qualname := "MagicMixin.__init__"
  flags := 134217743
  argcount := 1
  posonlyargcount := 1
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_mock_set_magics", "_safe_super", "MagicMixin", "__init__"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w20n_Lib_unittest_mock_py_MagicMixin___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_unittest_mock_py_MagicMixin___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_mock_set_magics" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt12 rt15 rt16 rt17 rt19 rt20 rt24 : Rt) (arg0 m2 self3 call4 g6 g8 call10 a13 arg1 mp14 arg2 callex18 m21 self22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w20n_Lib_unittest_mock_py_MagicMixin___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_mock_set_magics" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_safe_super" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "MagicMixin" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g6) (rt9) = .ok none (rt9)) →
    (isFunction (g6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [g8, arg0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call10) "__init__" (rt11) = .ok a13 rt12) →
    (mkDict (rt12) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    (∀ ctx, om.dictMerge ctx (mp14) (arg2) (rt16) = .ok none rt17) →
    ((isExactTuple (arg1) : RM Bool) (rt17) = .ok true (rt17)) →
    ((isFunction (a13) : RM Bool) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.callDict ctx (a13) (arg1) (mp14) (rt17) = .ok callex18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_mock_set_magics" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w20n_Lib_unittest_mock_py_MagicMixin___init___wp : w20n_Lib_unittest_mock_py_MagicMixin___init___spec := by
  unfold w20n_Lib_unittest_mock_py_MagicMixin___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def entries : List Entry := [
  { id := "bytecode-wp-w20n-Lib--weakrefset-py-WeakSet-symmetric-difference-update"
    pyFile := "Lib/_weakrefset.py"
    pyFns := ["WeakSet.symmetric_difference_update"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=029424073bb71fc0)."
    source := "Lib/_weakrefset.py:WeakSet.symmetric_difference_update"
    status := .proven
    prop := ``w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_spec
    thm := some ``w20n_Lib__weakrefset_py_WeakSet_symmetric_difference_update_wp },
  { id := "bytecode-wp-w20n-Lib--weakrefset-py-WeakSet-union"
    pyFile := "Lib/_weakrefset.py"
    pyFns := ["WeakSet.union"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=6bb1ffb21e8a3084)."
    source := "Lib/_weakrefset.py:WeakSet.union"
    status := .proven
    prop := ``w20n_Lib__weakrefset_py_WeakSet_union_spec
    thm := some ``w20n_Lib__weakrefset_py_WeakSet_union_wp },
  { id := "bytecode-wp-w20n-Lib-asyncio-base-events-py-BaseEventLoop-create-future"
    pyFile := "Lib/asyncio/base_events.py"
    pyFns := ["BaseEventLoop.create_future"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=829ca97d6d922016)."
    source := "Lib/asyncio/base_events.py:BaseEventLoop.create_future"
    status := .proven
    prop := ``w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_spec
    thm := some ``w20n_Lib_asyncio_base_events_py_BaseEventLoop_create_future_wp },
  { id := "bytecode-wp-w20n-Lib-asyncio-base-events-py-BaseEventLoop-time"
    pyFile := "Lib/asyncio/base_events.py"
    pyFns := ["BaseEventLoop.time"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=797b81f5fea1bf73)."
    source := "Lib/asyncio/base_events.py:BaseEventLoop.time"
    status := .proven
    prop := ``w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_spec
    thm := some ``w20n_Lib_asyncio_base_events_py_BaseEventLoop_time_wp },
  { id := "bytecode-wp-w20n-Lib-asyncio-base-events-py-BaseEventLoop--add-callback-signalsafe"
    pyFile := "Lib/asyncio/base_events.py"
    pyFns := ["BaseEventLoop._add_callback_signalsafe"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=d7d071dc22cd30ee)."
    source := "Lib/asyncio/base_events.py:BaseEventLoop._add_callback_signalsafe"
    status := .proven
    prop := ``w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_spec
    thm := some ``w20n_Lib_asyncio_base_events_py_BaseEventLoop__add_callback_signalsafe_wp },
  { id := "bytecode-wp-w20n-Lib-asyncio-base-subprocess-py-BaseSubprocessTransport-set-protocol"
    pyFile := "Lib/asyncio/base_subprocess.py"
    pyFns := ["BaseSubprocessTransport.set_protocol"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/asyncio/base_subprocess.py:BaseSubprocessTransport.set_protocol"
    status := .proven
    prop := ``w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_spec
    thm := some ``w20n_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_set_protocol_wp },
  { id := "bytecode-wp-w20n-Lib-asyncio-events-py-TimerHandle---hash--"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["TimerHandle.__hash__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/asyncio/events.py:TimerHandle.__hash__"
    status := .proven
    prop := ``w20n_Lib_asyncio_events_py_TimerHandle___hash___spec
    thm := some ``w20n_Lib_asyncio_events_py_TimerHandle___hash___wp },
  { id := "bytecode-wp-w20n-Lib-bdb-py-Bdb-set-step"
    pyFile := "Lib/bdb.py"
    pyFns := ["Bdb.set_step"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=687c6e2c38c7df38)."
    source := "Lib/bdb.py:Bdb.set_step"
    status := .proven
    prop := ``w20n_Lib_bdb_py_Bdb_set_step_spec
    thm := some ``w20n_Lib_bdb_py_Bdb_set_step_wp },
  { id := "bytecode-wp-w20n-Lib-doctest-py-DocTest---init--"
    pyFile := "Lib/doctest.py"
    pyFns := ["DocTest.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 3 paths, sha256=4360364ce397f593)."
    source := "Lib/doctest.py:DocTest.__init__"
    status := .proven
    prop := ``w20n_Lib_doctest_py_DocTest___init___spec
    thm := some ``w20n_Lib_doctest_py_DocTest___init___wp },
  { id := "bytecode-wp-w20n-Lib-http-client-py-HTTPConnection-request"
    pyFile := "Lib/http/client.py"
    pyFns := ["HTTPConnection.request"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=7b2473befb9bb5c6)."
    source := "Lib/http/client.py:HTTPConnection.request"
    status := .proven
    prop := ``w20n_Lib_http_client_py_HTTPConnection_request_spec
    thm := some ``w20n_Lib_http_client_py_HTTPConnection_request_wp },
  { id := "bytecode-wp-w20n-Lib-importlib-resources-readers-py-NamespaceReader--resolve"
    pyFile := "Lib/importlib/resources/readers.py"
    pyFns := ["NamespaceReader._resolve"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=c6d24498d6920a3c)."
    source := "Lib/importlib/resources/readers.py:NamespaceReader._resolve"
    status := .proven
    prop := ``w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_spec
    thm := some ``w20n_Lib_importlib_resources_readers_py_NamespaceReader__resolve_wp },
  { id := "bytecode-wp-w20n-Lib-http-cookies-py-SimpleCookie-value-encode"
    pyFile := "Lib/http/cookies.py"
    pyFns := ["SimpleCookie.value_encode"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=41984d94402b9162)."
    source := "Lib/http/cookies.py:SimpleCookie.value_encode"
    status := .proven
    prop := ``w20n_Lib_http_cookies_py_SimpleCookie_value_encode_spec
    thm := some ``w20n_Lib_http_cookies_py_SimpleCookie_value_encode_wp },
  { id := "bytecode-wp-w20n-Lib-pdb-py-Pdb-help-exec"
    pyFile := "Lib/pdb.py"
    pyFns := ["Pdb.help_exec"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=5ab63cad280a6daf)."
    source := "Lib/pdb.py:Pdb.help_exec"
    status := .proven
    prop := ``w20n_Lib_pdb_py_Pdb_help_exec_spec
    thm := some ``w20n_Lib_pdb_py_Pdb_help_exec_wp },
  { id := "bytecode-wp-w20n-Lib-typing-py-overload"
    pyFile := "Lib/typing.py"
    pyFns := ["overload"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=1e3d2d295df199ae)."
    source := "Lib/typing.py:overload"
    status := .proven
    prop := ``w20n_Lib_typing_py_overload_spec
    thm := some ``w20n_Lib_typing_py_overload_wp },
  { id := "bytecode-wp-w20n-Lib-unittest-mock-py-MagicMixin---init--"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["MagicMixin.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=943bdb22eb0e0ec1)."
    source := "Lib/unittest/mock.py:MagicMixin.__init__"
    status := .proven
    prop := ``w20n_Lib_unittest_mock_py_MagicMixin___init___spec
    thm := some ``w20n_Lib_unittest_mock_py_MagicMixin___init___wp }
]

end PyLean.Bytecode.Wave20n
