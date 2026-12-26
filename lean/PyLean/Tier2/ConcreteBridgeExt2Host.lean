import PyLean.Registry
import PyLean.Bytecode.LawfulBuiltin
import PyLean.Bytecode.WP
import PyLean.Tier2.ConcreteBridge
import PyLean.Tier2.ConcreteBridgeExt

/-!
PyLean.Tier2.ConcreteBridgeExt2Host — `HostExt2` and `concreteOMExt2` extending
`PyLean.Tier2.ConcreteBridge.concreteOM P` without modifying any frozen file.
-/

namespace PyLean.Tier2.ConcreteBridgeExt2

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Proto
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge
open PyLean.Tier2.ConcreteBridgeExt

/-- Optional host override returning a concrete `RM` result (`EStateM.Result Err Rt α`). -/
abbrev HostOp (α : Type) := Option (EStateM.Result Err Rt α)

/-- Host / C-extension override table for the 14 non-`Lawful` extended protocol ops.
`none` falls back directly to `concreteOM P`. -/
structure HostExt2 where
  call : String → List Val → List String → Rt → HostOp Val := fun _ _ _ _ => none
  callDict : Val → Val → Val → Rt → HostOp Val := fun _ _ _ _ => none
  importName : Frame → String → Val → Val → Rt → HostOp Val := fun _ _ _ _ _ => none
  importFrom : Val → String → Rt → HostOp Val := fun _ _ _ => none
  isLazyImport : Val → Rt → HostOp Bool := fun _ _ => none
  format : Val → Val → Rt → HostOp Val := fun _ _ _ => none
  repr : Val → Rt → HostOp Val := fun _ _ => none
  str : Val → Rt → HostOp Val := fun _ _ => none
  lookupSpecial : Val → String → Rt → HostOp (Option (Val × Val)) := fun _ _ _ => none
  dictMerge : Val → Val → Rt → HostOp (Option Val) := fun _ _ _ => none
  dictUpdate : Val → Val → Rt → HostOp Unit := fun _ _ _ => none
  listExtend : Val → Val → Rt → HostOp Unit := fun _ _ _ => none
  intrinsic1 : Frame → Nat → Val → Rt → HostOp Val := fun _ _ _ _ => none
  delAttr : Val → String → Rt → HostOp Unit := fun _ _ _ => none

/-- Empty `HostExt2` table: `concreteOMExt2 P .empty` agrees pointwise with `concreteOM P`. -/
def HostExt2.empty : HostExt2 := {}

/-- Lift a Wave 2b-2 `HostExt` (`.ok` outcomes on `.builtin` calls) into `HostExt2`. -/
def HostExt2.ofHostExt (ext : HostExt) : HostExt2 :=
  { call := fun n args kw rt =>
      match ext n args kw rt with
      | .ok (v, rt') => some (.ok v rt')
      | .error _ => none }

/-- Concrete `ObjModel` extending `concreteOM P` with `HostExt2` overrides. -/
def concreteOMExt2 (P : Program) (ext : HostExt2) : ObjModel :=
  { concreteOM P with
    call := fun ctx f args kw rt =>
      match f with
      | .builtin n =>
        match ext.call n args kw rt with
        | some r => r
        | none => (concreteOM P).call ctx f args kw rt
      | _ => (concreteOM P).call ctx f args kw rt
    callDict := fun ctx f args kw rt =>
      match ext.callDict f args kw rt with
      | some r => r
      | none => (concreteOM P).callDict ctx f args kw rt
    importName := fun ctx fr n fl lv rt =>
      match ext.importName fr n fl lv rt with
      | some r => r
      | none => (concreteOM P).importName ctx fr n fl lv rt
    importFrom := fun ctx m n rt =>
      match ext.importFrom m n rt with
      | some r => r
      | none => (concreteOM P).importFrom ctx m n rt
    isLazyImport := fun v rt =>
      match ext.isLazyImport v rt with
      | some r => r
      | none => (concreteOM P).isLazyImport v rt
    format := fun ctx v spec rt =>
      match ext.format v spec rt with
      | some r => r
      | none => (concreteOM P).format ctx v spec rt
    repr := fun ctx v rt =>
      match ext.repr v rt with
      | some r => r
      | none => (concreteOM P).repr ctx v rt
    str := fun ctx v rt =>
      match ext.str v rt with
      | some r => r
      | none => (concreteOM P).str ctx v rt
    lookupSpecial := fun ctx o n rt =>
      match ext.lookupSpecial o n rt with
      | some r => r
      | none => (concreteOM P).lookupSpecial ctx o n rt
    dictMerge := fun ctx d o rt =>
      match ext.dictMerge d o rt with
      | some r => r
      | none => (concreteOM P).dictMerge ctx d o rt
    dictUpdate := fun ctx d o rt =>
      match ext.dictUpdate d o rt with
      | some r => r
      | none => (concreteOM P).dictUpdate ctx d o rt
    listExtend := fun ctx l o rt =>
      match ext.listExtend l o rt with
      | some r => r
      | none => (concreteOM P).listExtend ctx l o rt
    intrinsic1 := fun ctx fr n v rt =>
      match ext.intrinsic1 fr n v rt with
      | some r => r
      | none => (concreteOM P).intrinsic1 ctx fr n v rt
    delAttr := fun ctx o n rt =>
      match ext.delAttr o n rt with
      | some r => r
      | none => (concreteOM P).delAttr ctx o n rt }

@[simp] theorem concreteOMExt2_getAttr (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).getAttr = (concreteOM P).getAttr := rfl
@[simp] theorem concreteOMExt2_getMethod (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).getMethod = (concreteOM P).getMethod := rfl
@[simp] theorem concreteOMExt2_setAttr (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).setAttr = (concreteOM P).setAttr := rfl
@[simp] theorem concreteOMExt2_isTrue (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).isTrue = (concreteOM P).isTrue := rfl
@[simp] theorem concreteOMExt2_binaryOp (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).binaryOp = (concreteOM P).binaryOp := rfl
@[simp] theorem concreteOMExt2_richCompare (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).richCompare = (concreteOM P).richCompare := rfl
@[simp] theorem concreteOMExt2_contains (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).contains = (concreteOM P).contains := rfl
@[simp] theorem concreteOMExt2_getItem (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).getItem = (concreteOM P).getItem := rfl
@[simp] theorem concreteOMExt2_setItem (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).setItem = (concreteOM P).setItem := rfl
@[simp] theorem concreteOMExt2_delItem (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).delItem = (concreteOM P).delItem := rfl
@[simp] theorem concreteOMExt2_negative (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).negative = (concreteOM P).negative := rfl
@[simp] theorem concreteOMExt2_invert (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).invert = (concreteOM P).invert := rfl
@[simp] theorem concreteOMExt2_iterNext (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).iterNext = (concreteOM P).iterNext := rfl
@[simp] theorem concreteOMExt2_hash (P : Program) (ext : HostExt2) :
    (concreteOMExt2 P ext).hash = (concreteOM P).hash := rfl

/-- `concreteOMExt2 P ext` preserves every `Lawful` slot contract of `concreteOM P`. -/
theorem concreteOMExt2_lawful (P : Program) (ext : HostExt2) : Lawful (concreteOMExt2 P ext) := by
  have h := concreteOM_lawful P
  exact {
    true_bool := h.true_bool, true_int := h.true_int, true_none := h.true_none
    true_str := h.true_str, true_list := h.true_list
    add_int := h.add_int, sub_int := h.sub_int, mul_int := h.mul_int
    add_float := h.add_float, sub_float := h.sub_float, mul_float := h.mul_float
    add_str := h.add_str, or_int := h.or_int, and_int := h.and_int, xor_int := h.xor_int
    subscr := h.subscr, list_item := h.list_item, list_item_neg := h.list_item_neg
    tuple_item := h.tuple_item, str_item := h.str_item
    cmp_int := h.cmp_int, cmp_float := h.cmp_float
    neg_int := h.neg_int, invert_int := h.invert_int
    range_next := h.range_next, store_list := h.store_list
    cmp_str := h.cmp_str, cmp_str_ne := h.cmp_str_ne
  }

end PyLean.Tier2.ConcreteBridgeExt2
