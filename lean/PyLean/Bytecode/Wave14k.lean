import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 14 (Wave14k): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave14k

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_code : Code :=
{
  name := "replaceChild"
  qualname := "Entity.replaceChild"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "cannot replace children of an entity node"]
  names := #["xml", "dom", "HierarchyRequestErr"]
  localsplusnames := #["self", "newChild", "oldChild"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "xml" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 : Rt) (g1 a4 m6 self7 call8 ev10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "xml" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "dom" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "HierarchyRequestErr" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.str "cannot replace children of an entity node"]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call8) (Val.null) (rt9) = .error (.exc ev10) rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev10)) (excFinalRt P { f with instrPtr := 32 } (ev10) (rt11)))

theorem w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_wp : w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_code : Code :=
{
  name := "hasFeature"
  qualname := "DOMImplementation.hasFeature"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str ""]
  names := #["lower", "_features"]
  localsplusnames := #["self", "feature", "version"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, evalCompareOp om ctx 88 (arg2) (.str "") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_wp : w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_code : Code :=
{
  name := "getInterface"
  qualname := "DOMImplementation.getInterface"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["hasFeature"]
  localsplusnames := #["self", "feature"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "hasFeature" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "hasFeature" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, .none]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (arg0) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "hasFeature" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, .none]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_wp : w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_code : Code :=
{
  name := "isElementContent"
  qualname := "ElementInfo.isElementContent"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.bool false]
  names := #[]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }

theorem w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_wp : w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_code : Code :=
{
  name := "isEmpty"
  qualname := "ElementInfo.isEmpty"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.str "Returns true iff this element is declared to have an EMPTY\ncontent model."]
  names := #[]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }

theorem w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_wp : w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_code : Code :=
{
  name := "isId"
  qualname := "ElementInfo.isId"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.str "Returns true iff the named attribute is a DTD-style ID."]
  names := #[]
  localsplusnames := #["self", "aname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }

theorem w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_wp : w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_code : Code :=
{
  name := "isIdNS"
  qualname := "ElementInfo.isIdNS"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.str "Returns true iff the identified attribute is a DTD-style ID."]
  names := #[]
  localsplusnames := #["self", "namespaceURI", "localName"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }

theorem w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_wp : w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py__clear_id_cache_code : Code :=
{
  name := "_clear_id_cache"
  qualname := "_clear_id_cache"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["nodeType", "Node", "DOCUMENT_NODE", "_id_cache", "clear", "_id_search_stack", "ownerDocument"]
  localsplusnames := #["node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py__clear_id_cache_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py__clear_id_cache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "nodeType" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w14k_Lib_xml_dom_minidom_py__clear_id_cache_wp : w14k_Lib_xml_dom_minidom_py__clear_id_cache_spec := by
  unfold w14k_Lib_xml_dom_minidom_py__clear_id_cache_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_code : Code :=
{
  name := "_get_elem_info"
  qualname := "Document._get_elem_info"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["namespaceURI", "localName", "tagName", "_elem_info", "get"]
  localsplusnames := #["self", "element", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "namespaceURI" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt9 rt11 rt15 : Rt) (arg1 a2 a6 a8 arg0 a10 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "namespaceURI" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "namespaceURI" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg1) "localName" (rt5) = .ok a8 rt7) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" ({ rt7 with heap := (rt7).heap.push (.tuple [a6, a8].toArray) }) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.ref (rt7).heap.size]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt9 rt13 : Rt) (arg1 a2 a6 arg0 a8 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "namespaceURI" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "tagName" (rt4) = .ok a6 rt5) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "get" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [a6]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_wp : w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_appendChild_code : Code :=
{
  name := "appendChild"
  qualname := "Document.appendChild"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str " cannot be child of ", .str "two document elements disallowed"]
  names := #["nodeType", "_child_node_types", "xml", "dom", "HierarchyRequestErr", "repr", "parentNode", "removeChild", "Node", "ELEMENT_NODE", "_get_documentElement", "appendChild"]
  localsplusnames := #["self", "node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_appendChild_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_appendChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "nodeType" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 : Rt) (arg1 a2 arg0 a4 g7 a10 m12 self13 g14 call16 g20 call22 call26 ev28 : Val) (cv18 cv24 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_appendChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "nodeType" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_child_node_types" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "xml" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "dom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "HierarchyRequestErr" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "repr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.str ctx (call16) (rt17) = .ok (.str cv18) rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "repr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg0]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.str ctx (call22) (rt23) = .ok (.str cv24) rt25) →
    (methodParts (m12) (rt25) = .ok none (rt25)) →
    (isFunction (m12) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str (String.join (([Val.str cv18, Val.str " cannot be child of ", Val.str cv24] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call26) (Val.null) (rt27) = .error (.exc ev28) rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .error (.exc (ev28)) (excFinalRt P { f with instrPtr := 84 } (ev28) (rt29)))

theorem w14k_Lib_xml_dom_minidom_py_Document_appendChild_wp : w14k_Lib_xml_dom_minidom_py_Document_appendChild_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_appendChild_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_unlink_code : Code :=
{
  name := "unlink"
  qualname := "Document.unlink"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["doctype", "unlink", "Node"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_unlink_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_unlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "doctype" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 : Rt) (arg0 a2 g3 m6 self7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_unlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "doctype" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "Node" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "unlink" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt10 rt12 rt13 rt17 : Rt) (arg0 a2 a4 m6 self7 call8 g11 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_unlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "doctype" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "doctype" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "unlink" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "doctype" (.none) (rt9) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "Node" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getMethod ctx (g11) "unlink" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg0]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_minidom_py_Document_unlink_wp : w14k_Lib_xml_dom_minidom_py_Document_unlink_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_unlink_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_createTextNode_code : Code :=
{
  name := "createTextNode"
  qualname := "Document.createTextNode"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "node contents must be a string"]
  names := #["isinstance", "str", "TypeError", "Text", "data", "ownerDocument"]
  localsplusnames := #["self", "data", "t"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_createTextNode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createTextNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt14 : Rt) (g1 arg1 g3 call5 g9 call11 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createTextNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Text" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call11) "data" (arg1) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (call11) "ownerDocument" (arg0) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call11) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg1 g3 call5 g9 call11 ev13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createTextNode_code) →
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
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "TypeError" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str "node contents must be a string"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call11) (Val.null) (rt12) = .error (.exc ev13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev13)) (excFinalRt P { f with instrPtr := 34 } (ev13) (rt14)))

theorem w14k_Lib_xml_dom_minidom_py_Document_createTextNode_wp : w14k_Lib_xml_dom_minidom_py_Document_createTextNode_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_createTextNode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_code : Code :=
{
  name := "createCDATASection"
  qualname := "Document.createCDATASection"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "node contents must be a string"]
  names := #["isinstance", "str", "TypeError", "CDATASection", "data", "ownerDocument"]
  localsplusnames := #["self", "data", "c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt14 : Rt) (g1 arg1 g3 call5 g9 call11 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "CDATASection" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call11) "data" (arg1) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (call11) "ownerDocument" (arg0) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call11) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg1 g3 call5 g9 call11 ev13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_code) →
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
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "TypeError" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str "node contents must be a string"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call11) (Val.null) (rt12) = .error (.exc ev13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev13)) (excFinalRt P { f with instrPtr := 34 } (ev13) (rt14)))

theorem w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_wp : w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_createAttribute_code : Code :=
{
  name := "createAttribute"
  qualname := "Document.createAttribute"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str ""]
  names := #["Attr", "ownerDocument", "value"]
  localsplusnames := #["self", "qName", "a"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_createAttribute_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createAttribute_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Attr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 : Rt) (g1 arg1 call3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createAttribute_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Attr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call3) "ownerDocument" (arg0) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (call3) "value" (.str "") (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call3) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_minidom_py_Document_createAttribute_wp : w14k_Lib_xml_dom_minidom_py_Document_createAttribute_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_createAttribute_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_code : Code :=
{
  name := "createAttributeNS"
  qualname := "Document.createAttributeNS"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str ""]
  names := #["_nssplit", "Attr", "ownerDocument", "value"]
  localsplusnames := #["self", "namespaceURI", "qualifiedName", "prefix", "localName", "a"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 5 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_nssplit" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt9 rt11 rt12 rt13 : Rt) (g1 arg2 call3 u5 u6 g8 arg1 call10 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_nssplit" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call3) 2 none : RM (List Val)) (rt4) = .ok [u5, u6] rt7) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "Attr" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg2, arg1, u6, u5]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call10) "ownerDocument" (arg0) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (call10) "value" (.str "") (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call10) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_wp : w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py_Document_importNode_code : Code :=
{
  name := "importNode"
  qualname := "Document.importNode"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "cannot import document nodes", .str "cannot import document type nodes"]
  names := #["nodeType", "Node", "DOCUMENT_NODE", "xml", "dom", "NotSupportedErr", "DOCUMENT_TYPE_NODE", "_clone_node"]
  localsplusnames := #["self", "node", "deep"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_importNode_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_importNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "nodeType" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w14k_Lib_xml_dom_minidom_py_Document_importNode_wp : w14k_Lib_xml_dom_minidom_py_Document_importNode_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_importNode_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_minidom_py_Document_renameNode_code : Code :=
{
  name := "renameNode"
  qualname := "Document.renameNode"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "cannot rename nodes from other documents;\nexpected ", .str ",\nfound ", .str "renameNode() only applies to element and attribute nodes", .str ":", .str "xmlns", .str "illegal use of 'xmlns' prefix", .str "illegal use of the 'xmlns' attribute"]
  names := #["ownerDocument", "xml", "dom", "WrongDocumentErr", "nodeType", "Node", "ELEMENT_NODE", "ATTRIBUTE_NODE", "NotSupportedErr", "EMPTY_NAMESPACE", "split", "XMLNS_NAMESPACE", "NamespaceErr", "ownerElement", "_is_id", "removeAttributeNode", "prefix", "_localName", "namespaceURI", "nodeName", "tagName", "name", "setAttributeNode", "setIdAttributeNode"]
  localsplusnames := #["self", "n", "namespaceURI", "name", "prefix", "localName", "element", "is_id"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 203 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 91 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .JUMP_FORWARD, arg := 109 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 94 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST, arg := 3 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_FORWARD, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .POP_JUMP_IF_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .STORE_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .STORE_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .STORE_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .STORE_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .POP_JUMP_IF_NONE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 7 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py_Document_renameNode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_renameNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "ownerDocument" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt15 rt17 rt19 : Rt) (arg1 a2 arg0 g3 a6 m8 self9 a13 call16 ev18 : Val) (cv10 cv14 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_renameNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "ownerDocument" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (a2) (arg0) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "xml" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "dom" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "WrongDocumentErr" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.str ctx (arg0) (rt7) = .ok (.str cv10) rt11) →
    (∀ ctx, om.getAttr ctx (arg1) "ownerDocument" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.str ctx (a13) (rt12) = .ok (.str cv14) rt15) →
    (methodParts (m8) (rt15) = .ok none (rt15)) →
    (isFunction (m8) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [.str (String.join (([Val.str "cannot rename nodes from other documents;\nexpected ", Val.str cv10, Val.str ",\nfound ", Val.str cv14] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call16) (Val.null) (rt17) = .error (.exc ev18) rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev18)) (excFinalRt P { f with instrPtr := 66 } (ev18) (rt19))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt17 rt19 rt23 rt25 : Rt) (arg1 a2 arg0 a4 g5 a8 g9 a12 g15 a18 m20 self21 call22 ev24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py_Document_renameNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "ownerDocument" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (a2) (arg0) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg1) "nodeType" (rt1) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "Node" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "ELEMENT_NODE" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "Node" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ATTRIBUTE_NODE" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (.ref (rt11).heap.size) (a4) ({ rt11 with heap := (rt11).heap.push (.tuple [a8, a12].toArray) }) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "xml" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "dom" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "NotSupportedErr" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [.str "renameNode() only applies to element and attribute nodes"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call22) (Val.null) (rt23) = .error (.exc ev24) rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev24)) (excFinalRt P { f with instrPtr := 144 } (ev24) (rt25)))

theorem w14k_Lib_xml_dom_minidom_py_Document_renameNode_wp : w14k_Lib_xml_dom_minidom_py_Document_renameNode_spec := by
  unfold w14k_Lib_xml_dom_minidom_py_Document_renameNode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_minidom_py__nssplit_code : Code :=
{
  name := "_nssplit"
  qualname := "_nssplit"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str ":"]
  names := #["split", "len"]
  localsplusnames := #["qualifiedName", "fields"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_minidom_py__nssplit_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_minidom_py__nssplit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "split" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w14k_Lib_xml_dom_minidom_py__nssplit_wp : w14k_Lib_xml_dom_minidom_py__nssplit_spec := by
  unfold w14k_Lib_xml_dom_minidom_py__nssplit_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code : Code :=
{
  name := "startPrefixMapping"
  qualname := "PullDOM.startPrefixMapping"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "_xmlns_attrs", .str "xmlns"]
  names := #["hasattr", "_xmlns_attrs", "append", "_ns_contexts", "_current_context", "copy"]
  localsplusnames := #["self", "prefix", "uri"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt16 rt18 rt21 rt23 rt27 rt29 rt31 rt32 rt34 : Rt) (g1 arg0 call3 a8 m10 self11 arg1 arg2 call14 a17 m19 self20 a22 m24 self25 call26 call28 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "append" (rt7) = .ok (m10, self11) rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok true rt13) →
    (methodParts (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok none ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) })) →
    (isFunction (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok false ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) })) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.ref (rt13).heap.size]) [] ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "append" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt18) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "copy" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m19) (rt27) = .ok none (rt27)) →
    (isFunction (m19) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt29) = .ok true rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setItem ctx (a33) (arg2) (arg1) (rt32) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt16 rt18 rt21 rt23 rt27 rt29 rt31 rt32 rt34 : Rt) (g1 arg0 call3 a8 m10 self11 arg1 arg2 call14 a17 m19 self20 a22 m24 self25 call26 call28 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "append" (rt7) = .ok (m10, self11) rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok true rt13) →
    (methodParts (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok none ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) })) →
    (isFunction (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok false ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) })) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.ref (rt13).heap.size]) [] ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "append" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt18) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "copy" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m19) (rt27) = .ok none (rt27)) →
    (isFunction (m19) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt29) = .ok false rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setItem ctx (a33) (arg2) (.none) (rt32) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt16 rt18 rt21 rt23 rt27 rt29 rt31 rt32 rt34 : Rt) (g1 arg0 call3 a8 m10 self11 arg1 arg2 call14 a17 m19 self20 a22 m24 self25 call26 call28 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "append" (rt7) = .ok (m10, self11) rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok false rt13) →
    (methodParts (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok none ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (isFunction (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok false ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.ref (rt13).heap.size]) [] ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "append" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt18) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "copy" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m19) (rt27) = .ok none (rt27)) →
    (isFunction (m19) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt29) = .ok true rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setItem ctx (a33) (arg2) (arg1) (rt32) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt16 rt18 rt21 rt23 rt27 rt29 rt31 rt32 rt34 : Rt) (g1 arg0 call3 a8 m10 self11 arg1 arg2 call14 a17 m19 self20 a22 m24 self25 call26 call28 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "append" (rt7) = .ok (m10, self11) rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok false rt13) →
    (methodParts (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok none ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (isFunction (m10) ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok false ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.ref (rt13).heap.size]) [] ({ rt13 with heap := (rt13).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "append" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt18) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "copy" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m19) (rt27) = .ok none (rt27)) →
    (isFunction (m19) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt29) = .ok false rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setItem ctx (a33) (arg2) (.none) (rt32) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt8 rt10 rt14 rt16 rt17 rt19 rt22 rt24 rt28 rt30 rt32 rt33 rt35 : Rt) (g1 arg0 call3 a9 m11 self12 arg1 arg2 call15 a18 m20 self21 a23 m25 self26 call27 call29 a34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_xmlns_attrs" (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list [].toArray) }) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "append" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok true rt14) →
    (methodParts (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) }) = .ok none ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) })) →
    (isFunction (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) }) = .ok false ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.ref (rt14).heap.size]) [] ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "append" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt19) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "copy" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m20) (rt28) = .ok none (rt28)) →
    (isFunction (m20) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt30) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setItem ctx (a34) (arg2) (arg1) (rt33) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt8 rt10 rt14 rt16 rt17 rt19 rt22 rt24 rt28 rt30 rt32 rt33 rt35 : Rt) (g1 arg0 call3 a9 m11 self12 arg1 arg2 call15 a18 m20 self21 a23 m25 self26 call27 call29 a34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_xmlns_attrs" (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list [].toArray) }) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "append" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok true rt14) →
    (methodParts (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) }) = .ok none ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) })) →
    (isFunction (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) }) = .ok false ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.ref (rt14).heap.size]) [] ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2].toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "append" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt19) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "copy" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m20) (rt28) = .ok none (rt28)) →
    (isFunction (m20) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt30) = .ok false rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setItem ctx (a34) (arg2) (.none) (rt33) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt8 rt10 rt14 rt16 rt17 rt19 rt22 rt24 rt28 rt30 rt32 rt33 rt35 : Rt) (g1 arg0 call3 a9 m11 self12 arg1 arg2 call15 a18 m20 self21 a23 m25 self26 call27 call29 a34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_xmlns_attrs" (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list [].toArray) }) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "append" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok false rt14) →
    (methodParts (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok none ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (isFunction (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok false ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.ref (rt14).heap.size]) [] ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "append" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt19) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "copy" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m20) (rt28) = .ok none (rt28)) →
    (isFunction (m20) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt30) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setItem ctx (a34) (arg2) (arg1) (rt33) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt8 rt10 rt14 rt16 rt17 rt19 rt22 rt24 rt28 rt30 rt32 rt33 rt35 : Rt) (g1 arg0 call3 a9 m11 self12 arg1 arg2 call15 a18 m20 self21 a23 m25 self26 call27 call29 a34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "_xmlns_attrs"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_xmlns_attrs" (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list [].toArray) }) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_xmlns_attrs" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "append" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok false rt14) →
    (methodParts (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok none ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (isFunction (m11) ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok false ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.ref (rt14).heap.size]) [] ({ rt14 with heap := (rt14).heap.push (.tuple [.str "xmlns", arg2].toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ns_contexts" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "append" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt19) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "copy" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m20) (rt28) = .ok none (rt28)) →
    (isFunction (m20) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt30) = .ok false rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "_current_context" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setItem ctx (a34) (arg2) (.none) (rt33) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_wp : w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_code : Code :=
{
  name := "startDocument"
  qualname := "PullDOM.startDocument"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["documentFactory", "xml.dom.minidom", "dom", "minidom", "Document", "implementation"]
  localsplusnames := #["self", "xml"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 6 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "documentFactory" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt9 rt11 rt13 : Rt) (arg0 a2 mod3 a6 a8 a10 a12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "documentFactory" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx (fr : Frame), om.importName ctx fr "xml.dom.minidom" (.none) (Val.int 0) (rt1) = .ok mod3 rt4) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (mod3) "dom" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (a6) "minidom" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "Document" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "implementation" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "documentFactory" (a12) (rt11) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "documentFactory" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_wp : w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_code : Code :=
{
  name := "error"
  qualname := "ErrorHandler.error"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.none]
  names := #[]
  localsplusnames := #["self", "exception"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, doRaise om ctx (arg1) (Val.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_wp : w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_code : Code :=
{
  name := "fatalError"
  qualname := "ErrorHandler.fatalError"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.none]
  names := #[]
  localsplusnames := #["self", "exception"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, doRaise om ctx (arg1) (Val.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_wp : w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_spec
  intros
  bytecode_wp


def w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_code : Code :=
{
  name := "reset"
  qualname := "DOMEventStream.reset"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Discard unread events and prepare for parsing a new document."]
  names := #["PullDOM", "pulldom", "parser", "setFeature", "xml", "sax", "handler", "feature_namespaces", "setContentHandler"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt12 rt13 rt15 rt17 rt20 rt21 rt23 rt26 rt29 : Rt) (g1 call3 arg0 a7 m9 self10 g11 a14 a16 a18 call19 a22 m24 self25 a27 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "pulldom" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "setFeature" (rt6) = .ok (m9, self10) rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "xml" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "sax" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "handler" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (a16) "feature_namespaces" (rt15) = .ok a18 rt17) →
    (methodParts (m9) (rt17) = .ok none (rt17)) →
    (isFunction (m9) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a18, Val.int 1]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "setContentHandler" (rt21) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt23) = .ok a27 rt26) →
    (methodParts (m24) (rt26) = .ok none (rt26)) →
    (isFunction (m24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_wp : w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___code : Code :=
{
  name := "__next__"
  qualname := "DOMEventStream.__next__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["getEvent", "StopIteration"]
  localsplusnames := #["self", "rc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getEvent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getEvent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call4) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 : Rt) (arg0 m2 self3 call4 g8 ev10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getEvent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "StopIteration" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, doRaise om ctx (g8) (Val.null) (rt9) = .error (.exc ev10) rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev10)) (excFinalRt P { f with instrPtr := 33 } (ev10) (rt11)))

theorem w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___wp : w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_code : Code :=
{
  name := "expandNode"
  qualname := "DOMEventStream.expandNode"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Expand all children of the node into the node."]
  names := #["getEvent", "END_ELEMENT", "appendChild", "START_ELEMENT", "append"]
  localsplusnames := #["self", "node", "event", "parents", "token", "cur_node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 108 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_BACKWARD, arg := 115 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getEvent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (arg0 m2 self3 call4 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "getEvent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) ({ rt5 with heap := (rt5).heap.push (.list [arg1].toArray) }) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt10 : Rt) (arg0 m2 self3 call4 arg1 u8 u9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "getEvent" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) ({ rt5 with heap := (rt5).heap.push (.list [arg1].toArray) }) = .ok true rt7) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt7) = .ok [u8, u9] rt10) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (((((if pyIs (rt10) (u9) (arg1) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_wp : w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code : Code :=
{
  name := "getEvent"
  qualname := "DOMEventStream.getEvent"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return the next (event, node) tuple, or None at the end."]
  names := #["pulldom", "firstEvent", "lastEvent", "stream", "read", "bufsize", "parser", "close", "feed"]
  localsplusnames := #["self", "buf", "rc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 103 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 137 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt16 rt17 rt19 rt22 rt24 rt25 rt27 rt30 rt32 rt33 rt35 rt37 : Rt) (arg0 a2 a4 res5 a10 a12 res13 a18 a20 res21 res23 a26 a28 res29 res31 a34 a36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (a12) (Val.int 1) (rt11) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a18) "firstEvent" (rt17) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (Val.int 1) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.binaryOp ctx 26 (res21) (Val.int 0) (rt22) = .ok res23 rt24) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (a26) "firstEvent" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.binaryOp ctx 26 (a28) (Val.int 1) (rt27) = .ok res29 rt30) →
    (∀ ctx, om.binaryOp ctx 26 (res29) (Val.int 1) (rt30) = .ok res31 rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (a34) "firstEvent" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.setItem ctx (a36) (Val.int 1) (res31) (rt35) = .ok () rt37) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (res23) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt23 rt24 rt26 rt29 rt31 rt32 rt34 rt37 rt39 rt40 rt42 rt44 : Rt) (arg0 a2 a4 res5 a10 a12 a14 a17 a19 res20 a25 a27 res28 res30 a33 a35 res36 res38 a41 a43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (a14) "lastEvent" (a12) (rt13) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (a17) "firstEvent" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.binaryOp ctx 26 (a19) (Val.int 1) (rt18) = .ok res20 rt21) →
    (∀ ctx, om.isTrue ctx (res20) (rt21) = .ok true rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getAttr ctx (a25) "firstEvent" (rt24) = .ok a27 rt26) →
    (∀ ctx, om.binaryOp ctx 26 (a27) (Val.int 1) (rt26) = .ok res28 rt29) →
    (∀ ctx, om.binaryOp ctx 26 (res28) (Val.int 0) (rt29) = .ok res30 rt31) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.getAttr ctx (a33) "firstEvent" (rt32) = .ok a35 rt34) →
    (∀ ctx, om.binaryOp ctx 26 (a35) (Val.int 1) (rt34) = .ok res36 rt37) →
    (∀ ctx, om.binaryOp ctx 26 (res36) (Val.int 1) (rt37) = .ok res38 rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.getAttr ctx (a41) "firstEvent" (rt40) = .ok a43 rt42) →
    (∀ ctx, om.setItem ctx (a43) (Val.int 1) (res38) (rt42) = .ok () rt44) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (res30) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt16 rt17 rt19 rt22 rt25 rt27 rt28 rt30 rt34 : Rt) (arg0 a2 a4 res5 a10 a12 res13 a18 m20 self21 a23 call24 a29 m31 self32 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (a12) (Val.int 1) (rt11) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "read" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok false rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "close" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) []) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt23 rt24 rt26 rt29 rt32 rt34 rt35 rt37 rt41 : Rt) (arg0 a2 a4 res5 a10 a12 a14 a17 a19 res20 a25 m27 self28 a30 call31 a36 m38 self39 call40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (a14) "lastEvent" (a12) (rt13) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (a17) "firstEvent" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.binaryOp ctx 26 (a19) (Val.int 1) (rt18) = .ok res20 rt21) →
    (∀ ctx, om.isTrue ctx (res20) (rt21) = .ok false rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "read" (rt24) = .ok (m27, self28) rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt26) = .ok a30 rt29) →
    (methodParts (m27) (rt29) = .ok none (rt29)) →
    (isFunction (m27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a30]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok false rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "close" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) []) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt16 rt17 rt19 rt22 rt25 rt27 rt28 rt30 rt34 rt35 rt37 rt40 rt42 rt43 rt45 rt48 rt50 rt51 rt53 rt56 rt58 rt59 rt61 rt63 : Rt) (arg0 a2 a4 res5 a10 a12 res13 a18 m20 self21 a23 call24 a29 m31 self32 call33 a36 a38 res39 a44 a46 res47 res49 a52 a54 res55 res57 a60 a62 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (a12) (Val.int 1) (rt11) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "read" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "feed" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [call24]) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getAttr ctx (a36) "firstEvent" (rt35) = .ok a38 rt37) →
    (∀ ctx, om.binaryOp ctx 26 (a38) (Val.int 1) (rt37) = .ok res39 rt40) →
    (∀ ctx, om.isTrue ctx (res39) (rt40) = .ok true rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (a44) "firstEvent" (rt43) = .ok a46 rt45) →
    (∀ ctx, om.binaryOp ctx 26 (a46) (Val.int 1) (rt45) = .ok res47 rt48) →
    (∀ ctx, om.binaryOp ctx 26 (res47) (Val.int 0) (rt48) = .ok res49 rt50) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getAttr ctx (a52) "firstEvent" (rt51) = .ok a54 rt53) →
    (∀ ctx, om.binaryOp ctx 26 (a54) (Val.int 1) (rt53) = .ok res55 rt56) →
    (∀ ctx, om.binaryOp ctx 26 (res55) (Val.int 1) (rt56) = .ok res57 rt58) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt58) = .ok a60 rt59) →
    (∀ ctx, om.getAttr ctx (a60) "firstEvent" (rt59) = .ok a62 rt61) →
    (∀ ctx, om.setItem ctx (a62) (Val.int 1) (res57) (rt61) = .ok () rt63) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (res49) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt23 rt24 rt26 rt29 rt32 rt34 rt35 rt37 rt41 rt42 rt44 rt47 rt49 rt50 rt52 rt55 rt57 rt58 rt60 rt63 rt65 rt66 rt68 rt70 : Rt) (arg0 a2 a4 res5 a10 a12 a14 a17 a19 res20 a25 m27 self28 a30 call31 a36 m38 self39 call40 a43 a45 res46 a51 a53 res54 res56 a59 a61 res62 res64 a67 a69 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (a14) "lastEvent" (a12) (rt13) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (a17) "firstEvent" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.binaryOp ctx 26 (a19) (Val.int 1) (rt18) = .ok res20 rt21) →
    (∀ ctx, om.isTrue ctx (res20) (rt21) = .ok false rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "read" (rt24) = .ok (m27, self28) rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt26) = .ok a30 rt29) →
    (methodParts (m27) (rt29) = .ok none (rt29)) →
    (isFunction (m27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a30]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok true rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "feed" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [call31]) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.getAttr ctx (a43) "firstEvent" (rt42) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 26 (a45) (Val.int 1) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.isTrue ctx (res46) (rt47) = .ok true rt49) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.getAttr ctx (a51) "firstEvent" (rt50) = .ok a53 rt52) →
    (∀ ctx, om.binaryOp ctx 26 (a53) (Val.int 1) (rt52) = .ok res54 rt55) →
    (∀ ctx, om.binaryOp ctx 26 (res54) (Val.int 0) (rt55) = .ok res56 rt57) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.getAttr ctx (a59) "firstEvent" (rt58) = .ok a61 rt60) →
    (∀ ctx, om.binaryOp ctx 26 (a61) (Val.int 1) (rt60) = .ok res62 rt63) →
    (∀ ctx, om.binaryOp ctx 26 (res62) (Val.int 1) (rt63) = .ok res64 rt65) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt65) = .ok a67 rt66) →
    (∀ ctx, om.getAttr ctx (a67) "firstEvent" (rt66) = .ok a69 rt68) →
    (∀ ctx, om.setItem ctx (a69) (Val.int 1) (res64) (rt68) = .ok () rt70) →
    ∀ fuel : Nat, evalFrame P om (fuel + 70) f none rt = .ok (res56) { rt70 with pyRecursionRemaining := (rt70).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt16 rt17 rt19 rt22 rt25 rt27 rt28 rt30 rt34 rt35 rt37 rt40 rt42 rt43 rt45 rt48 rt51 rt53 rt54 rt56 rt60 : Rt) (arg0 a2 a4 res5 a10 a12 res13 a18 m20 self21 a23 call24 a29 m31 self32 call33 a36 a38 res39 a44 m46 self47 a49 call50 a55 m57 self58 call59 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (a12) (Val.int 1) (rt11) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "read" (rt17) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "feed" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [call24]) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getAttr ctx (a36) "firstEvent" (rt35) = .ok a38 rt37) →
    (∀ ctx, om.binaryOp ctx 26 (a38) (Val.int 1) (rt37) = .ok res39 rt40) →
    (∀ ctx, om.isTrue ctx (res39) (rt40) = .ok false rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "read" (rt43) = .ok (m46, self47) rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt45) = .ok a49 rt48) →
    (methodParts (m46) (rt48) = .ok none (rt48)) →
    (isFunction (m46) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) [a49]) [] (rt48) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call50) (rt51) = .ok false rt53) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt53) = .ok a55 rt54) →
    (∀ ctx, om.getMethod ctx (a55) "close" (rt54) = .ok (m57, self58) rt56) →
    (methodParts (m57) (rt56) = .ok none (rt56)) →
    (isFunction (m57) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m57) (withSelf (self58) []) [] (rt56) = .ok call59 rt60) →
    (rt60.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 60) f none rt = .ok (.none) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt23 rt24 rt26 rt29 rt32 rt34 rt35 rt37 rt41 rt42 rt44 rt47 rt49 rt50 rt52 rt55 rt58 rt60 rt61 rt63 rt67 : Rt) (arg0 a2 a4 res5 a10 a12 a14 a17 a19 res20 a25 m27 self28 a30 call31 a36 m38 self39 call40 a43 a45 res46 a51 m53 self54 a56 call57 a62 m64 self65 call66 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.isTrue ctx (res5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (a14) "lastEvent" (a12) (rt13) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (a17) "firstEvent" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.binaryOp ctx 26 (a19) (Val.int 1) (rt18) = .ok res20 rt21) →
    (∀ ctx, om.isTrue ctx (res20) (rt21) = .ok false rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "read" (rt24) = .ok (m27, self28) rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt26) = .ok a30 rt29) →
    (methodParts (m27) (rt29) = .ok none (rt29)) →
    (isFunction (m27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a30]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok true rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "feed" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [call31]) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.getAttr ctx (a43) "firstEvent" (rt42) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 26 (a45) (Val.int 1) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.isTrue ctx (res46) (rt47) = .ok false rt49) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.getMethod ctx (a51) "read" (rt50) = .ok (m53, self54) rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt52) = .ok a56 rt55) →
    (methodParts (m53) (rt55) = .ok none (rt55)) →
    (isFunction (m53) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m53) (withSelf (self54) [a56]) [] (rt55) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call57) (rt58) = .ok false rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "parser" (rt60) = .ok a62 rt61) →
    (∀ ctx, om.getMethod ctx (a62) "close" (rt61) = .ok (m64, self65) rt63) →
    (methodParts (m64) (rt63) = .ok none (rt63)) →
    (isFunction (m64) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m64) (withSelf (self65) []) [] (rt63) = .ok call66 rt67) →
    (rt67.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt67 with pyRecursionRemaining := (rt67).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_wp : w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_code : Code :=
{
  name := "_emit"
  qualname := "DOMEventStream._emit"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Fallback replacement for getEvent() that emits\nthe events that _slurp() read previously.\n"]
  names := #["pulldom", "firstEvent"]
  localsplusnames := #["self", "rc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt16 rt17 rt19 rt21 : Rt) (arg0 a2 a4 res5 res7 a10 a12 res13 res15 a18 a20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "firstEvent" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (Val.int 1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 26 (res5) (Val.int 0) (rt6) = .ok res7 rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (a10) "firstEvent" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (a12) (Val.int 1) (rt11) = .ok res13 rt14) →
    (∀ ctx, om.binaryOp ctx 26 (res13) (Val.int 1) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a18) "firstEvent" (rt17) = .ok a20 rt19) →
    (∀ ctx, om.setItem ctx (a20) (Val.int 1) (res15) (rt19) = .ok () rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (res7) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_wp : w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_code : Code :=
{
  name := "startElementNS"
  qualname := "SAX2DOM.startElementNS"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.int (1), .int (-2)]
  names := #["PullDOM", "startElementNS", "elementStack", "appendChild"]
  localsplusnames := #["self", "name", "tagName", "attrs", "curNode", "parentNode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt12 rt15 rt16 rt20 : Rt) (g1 m4 self5 arg0 arg1 arg2 arg3 call6 a9 res10 a13 res14 m17 self18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "startElementNS" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1, arg2, arg3]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "elementStack" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.int (-1)) (rt8) = .ok res10 rt11) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "elementStack" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (.int (-2)) (rt12) = .ok res14 rt15) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (res14) "appendChild" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [res10]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_wp : w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_code : Code :=
{
  name := "startElement"
  qualname := "SAX2DOM.startElement"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1), .int (-2)]
  names := #["PullDOM", "startElement", "elementStack", "appendChild"]
  localsplusnames := #["self", "name", "attrs", "curNode", "parentNode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt12 rt15 rt16 rt20 : Rt) (g1 m4 self5 arg0 arg1 arg2 call6 a9 res10 a13 res14 m17 self18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "startElement" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1, arg2]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "elementStack" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.int (-1)) (rt8) = .ok res10 rt11) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "elementStack" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (.int (-2)) (rt12) = .ok res14 rt15) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (res14) "appendChild" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [res10]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_wp : w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_code : Code :=
{
  name := "processingInstruction"
  qualname := "SAX2DOM.processingInstruction"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["PullDOM", "processingInstruction", "lastEvent", "elementStack", "appendChild"]
  localsplusnames := #["self", "target", "data", "node", "parentNode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt13 rt14 rt17 rt18 rt22 : Rt) (g1 m4 self5 arg0 arg1 arg2 call6 a9 res10 res12 a15 res16 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PullDOM" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "processingInstruction" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1, arg2]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "lastEvent" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (Val.int 0) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.binaryOp ctx 26 (res10) (Val.int 1) (rt11) = .ok res12 rt13) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "elementStack" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.binaryOp ctx 26 (a15) (.int (-1)) (rt14) = .ok res16 rt17) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (res16) "appendChild" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [res12]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_wp : w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_spec := by
  unfold w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Entity-replaceChild"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Entity.replaceChild"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=fc5c28de7da9e3e9)."
    source := "Lib/xml/dom/minidom.py:Entity.replaceChild"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Entity_replaceChild_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-DOMImplementation-hasFeature"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["DOMImplementation.hasFeature"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 1 paths, sha256=844945bee16c43de)."
    source := "Lib/xml/dom/minidom.py:DOMImplementation.hasFeature"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_DOMImplementation_hasFeature_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-DOMImplementation-getInterface"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["DOMImplementation.getInterface"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=c499ea39a70a0f3e)."
    source := "Lib/xml/dom/minidom.py:DOMImplementation.getInterface"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-ElementInfo-isElementContent"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["ElementInfo.isElementContent"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=30e583d951e617da)."
    source := "Lib/xml/dom/minidom.py:ElementInfo.isElementContent"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-ElementInfo-isEmpty"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["ElementInfo.isEmpty"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=30e583d951e617da)."
    source := "Lib/xml/dom/minidom.py:ElementInfo.isEmpty"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-ElementInfo-isId"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["ElementInfo.isId"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=30e583d951e617da)."
    source := "Lib/xml/dom/minidom.py:ElementInfo.isId"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-ElementInfo-isIdNS"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["ElementInfo.isIdNS"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=30e583d951e617da)."
    source := "Lib/xml/dom/minidom.py:ElementInfo.isIdNS"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py--clear-id-cache"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["_clear_id_cache"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 1 paths, sha256=8589651c49c6d2cd)."
    source := "Lib/xml/dom/minidom.py:_clear_id_cache"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py__clear_id_cache_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py__clear_id_cache_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document--get-elem-info"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document._get_elem_info"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=d641bd127fe58e87)."
    source := "Lib/xml/dom/minidom.py:Document._get_elem_info"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-appendChild"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.appendChild"]
    statement := "Certified bytecode WP with E37 blind external spec (10/11 non-trivial mutants killed, 2 paths, sha256=2f9e8bff01b7b145)."
    source := "Lib/xml/dom/minidom.py:Document.appendChild"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_appendChild_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_appendChild_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-unlink"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.unlink"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=f52b77d04bfbb9d4)."
    source := "Lib/xml/dom/minidom.py:Document.unlink"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_unlink_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_unlink_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-createTextNode"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.createTextNode"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=852b85100eeac295)."
    source := "Lib/xml/dom/minidom.py:Document.createTextNode"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_createTextNode_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_createTextNode_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-createCDATASection"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.createCDATASection"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=852b85100eeac295)."
    source := "Lib/xml/dom/minidom.py:Document.createCDATASection"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_createCDATASection_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-createAttribute"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.createAttribute"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=664734b94cbbb1da)."
    source := "Lib/xml/dom/minidom.py:Document.createAttribute"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_createAttribute_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_createAttribute_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-createAttributeNS"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.createAttributeNS"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=fbca2bfbf679ce53)."
    source := "Lib/xml/dom/minidom.py:Document.createAttributeNS"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_createAttributeNS_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-importNode"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.importNode"]
    statement := "Certified bytecode WP with E37 blind external spec (6/8 non-trivial mutants killed, 1 paths, sha256=a9d4c27f08d17fcc)."
    source := "Lib/xml/dom/minidom.py:Document.importNode"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_importNode_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_importNode_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py-Document-renameNode"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["Document.renameNode"]
    statement := "Certified bytecode WP with E37 blind external spec (12/16 non-trivial mutants killed, 3 paths, sha256=7e29ab11a019d40e)."
    source := "Lib/xml/dom/minidom.py:Document.renameNode"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py_Document_renameNode_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py_Document_renameNode_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-minidom-py--nssplit"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["_nssplit"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 1 paths, sha256=50e3b289891ca148)."
    source := "Lib/xml/dom/minidom.py:_nssplit"
    status := .proven
    prop := ``w14k_Lib_xml_dom_minidom_py__nssplit_spec
    thm := some ``w14k_Lib_xml_dom_minidom_py__nssplit_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-PullDOM-startPrefixMapping"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["PullDOM.startPrefixMapping"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 9 paths, sha256=909523d4d61eb263)."
    source := "Lib/xml/dom/pulldom.py:PullDOM.startPrefixMapping"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_PullDOM_startPrefixMapping_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-PullDOM-startDocument"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["PullDOM.startDocument"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=d0b352931b18e444)."
    source := "Lib/xml/dom/pulldom.py:PullDOM.startDocument"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-ErrorHandler-error"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["ErrorHandler.error"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=e64f548d11d810ea)."
    source := "Lib/xml/dom/pulldom.py:ErrorHandler.error"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_ErrorHandler_error_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-ErrorHandler-fatalError"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["ErrorHandler.fatalError"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=e64f548d11d810ea)."
    source := "Lib/xml/dom/pulldom.py:ErrorHandler.fatalError"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_ErrorHandler_fatalError_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-DOMEventStream-reset"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["DOMEventStream.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=863dd46b54477256)."
    source := "Lib/xml/dom/pulldom.py:DOMEventStream.reset"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream_reset_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-DOMEventStream---next--"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["DOMEventStream.__next__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=79952b5d949d51b1)."
    source := "Lib/xml/dom/pulldom.py:DOMEventStream.__next__"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-DOMEventStream-expandNode"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["DOMEventStream.expandNode"]
    statement := "Certified bytecode WP with E37 blind external spec (8/10 non-trivial mutants killed, 3 paths, sha256=f95296a2e97a1185)."
    source := "Lib/xml/dom/pulldom.py:DOMEventStream.expandNode"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-DOMEventStream-getEvent"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["DOMEventStream.getEvent"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 9 paths, sha256=94bd80cd0d11f203)."
    source := "Lib/xml/dom/pulldom.py:DOMEventStream.getEvent"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-DOMEventStream--emit"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["DOMEventStream._emit"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=a5630c132b9bf9d5)."
    source := "Lib/xml/dom/pulldom.py:DOMEventStream._emit"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_DOMEventStream__emit_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-SAX2DOM-startElementNS"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["SAX2DOM.startElementNS"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=b9211f28e2c5b838)."
    source := "Lib/xml/dom/pulldom.py:SAX2DOM.startElementNS"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-SAX2DOM-startElement"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["SAX2DOM.startElement"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=820d5d6aaf7c72db)."
    source := "Lib/xml/dom/pulldom.py:SAX2DOM.startElement"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_wp },
  { id := "bytecode-wp-w14k-Lib-xml-dom-pulldom-py-SAX2DOM-processingInstruction"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["SAX2DOM.processingInstruction"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=4b817672ccfe2486)."
    source := "Lib/xml/dom/pulldom.py:SAX2DOM.processingInstruction"
    status := .proven
    prop := ``w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_spec
    thm := some ``w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_wp }
]

end PyLean.Bytecode.Wave14k
