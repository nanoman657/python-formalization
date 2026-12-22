import PyLean.Registry
import PyLean.Bytecode.LawfulBuiltin
import PyLean.Bytecode.WP
import PyLean.Tier2.ConcreteBridge

/-!
PyLean.Tier2.ConcreteBridgeExt — Wave 2b-2 (Gap 5 / B1): Heap-Backed `ObjModel` Bridge Extension.

Extends `PyLean.Tier2.ConcreteBridge.concreteOM P` without modifying `ConcreteBridge.lean`:
  * `concreteOMExt P ext`: extends `concreteOM P` with a concrete host/C-extension callable
    table `HostExt` for `.builtin` calls while preserving `Lawful` and all builtin slots by `rfl`.
  * `PlainInst`: concrete heap-backed instance of a plain Python class (`mro = [c, object]`,
    empty class dict, no `__slots__`, `__dict__` materialized).
  * `ObjModel`-free predicates and soundness theorems for `getAttr`, `getMethod`, `setAttr`,
    `call`, `loadGlobal`, `isTrue`, `binaryOp` (including `nb = 26` subscript), `evalCompareOp`,
    `negative`, and `invert`.
-/

namespace PyLean.Tier2.ConcreteBridgeExt

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Proto
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge

/-! ### 1. Extended Concrete `ObjModel` (`concreteOMExt`) -/

/-- Concrete table of host / C-extension callables keyed by builtin name. -/
abbrev HostExt := String → List Val → List String → Rt → Except Err (Val × Rt)

/-- `concreteOM P` extended with `HostExt` dispatch for `.builtin` calls. -/
def concreteOMExt (P : Program) (ext : HostExt) : ObjModel :=
  { concreteOM P with
    call := fun ctx f args kw rt =>
      match f with
      | .builtin n =>
        match ext n args kw rt with
        | .ok (v, rt') => .ok v rt'
        | .error _ => (concreteOM P).call ctx f args kw rt
      | _ => (concreteOM P).call ctx f args kw rt }

@[simp] theorem concreteOMExt_getAttr (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).getAttr = (concreteOM P).getAttr := rfl
@[simp] theorem concreteOMExt_getMethod (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).getMethod = (concreteOM P).getMethod := rfl
@[simp] theorem concreteOMExt_setAttr (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).setAttr = (concreteOM P).setAttr := rfl
@[simp] theorem concreteOMExt_isTrue (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).isTrue = (concreteOM P).isTrue := rfl
@[simp] theorem concreteOMExt_binaryOp (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).binaryOp = (concreteOM P).binaryOp := rfl
@[simp] theorem concreteOMExt_richCompare (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).richCompare = (concreteOM P).richCompare := rfl
@[simp] theorem concreteOMExt_negative (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).negative = (concreteOM P).negative := rfl
@[simp] theorem concreteOMExt_invert (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).invert = (concreteOM P).invert := rfl
@[simp] theorem concreteOMExt_getItem (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).getItem = (concreteOM P).getItem := rfl
@[simp] theorem concreteOMExt_setItem (P : Program) (ext : HostExt) :
    (concreteOMExt P ext).setItem = (concreteOM P).setItem := rfl

/-- `concreteOMExt P ext` preserves every `Lawful` slot contract of `concreteOM P`. -/
theorem concreteOMExt_lawful (P : Program) (ext : HostExt) : Lawful (concreteOMExt P ext) := by
  have h := concreteOM_lawful P
  exact {
    true_bool := h.true_bool
    true_int := h.true_int
    true_none := h.true_none
    true_str := h.true_str
    true_list := h.true_list
    add_int := h.add_int
    sub_int := h.sub_int
    mul_int := h.mul_int
    add_float := h.add_float
    sub_float := h.sub_float
    mul_float := h.mul_float
    add_str := h.add_str
    or_int := h.or_int
    and_int := h.and_int
    xor_int := h.xor_int
    subscr := h.subscr
    list_item := h.list_item
    list_item_neg := h.list_item_neg
    tuple_item := h.tuple_item
    str_item := h.str_item
    cmp_int := h.cmp_int
    cmp_float := h.cmp_float
    neg_int := h.neg_int
    invert_int := h.invert_int
    range_next := h.range_next
    store_list := h.store_list
    cmp_str := h.cmp_str
    cmp_str_ne := h.cmp_str_ne
  }

/-! ### 2. Concrete Heap Instance Predicate (`PlainInst`) & Lookup Lemmas -/

/-- A plain heap-allocated Python instance whose class has `mro = [c, object]`,
an empty class dict, no `__slots__`, a materialized `__dict__`, and no exception/builtin base. -/
structure PlainInst (rt : Rt) (a c cd d : Addr) (i : InstObj) (clsObj : ClassObj) : Prop where
  hInst : rt.heap[a]? = some (.inst i)
  hClsRef : i.cls = .ref c
  hDictRef : i.dict = .ref d
  hNoExc : i.exc = none
  hClsObj : rt.heap[c]? = some (.cls clsObj)
  hMro : clsObj.mro = [.ref c, .cls "object"]
  hClsDict : clsObj.dict = cd
  hClsDictEmpty : ∃ ver, rt.heap[cd]? = some (.dict { entries := #[], version := ver })
  hNoSlots : clsObj.slots = []
  hHasDict : clsObj.hasDict = true
  hBaseNull : i.base = .null

theorem dictGetStr_empty_dict (rt : Rt) (cd : Addr) (ver : Nat) (name : String)
    (h : rt.heap[cd]? = some (.dict { entries := #[], version := ver })) :
    dictGetStr (.ref cd) name rt = .ok none rt := by
  simp [dictGetStr, getDict, getObj, h, dictFind, dictFind.go, bind, EStateM.bind, pure,
    EStateM.pure]

theorem userLookup_plainInst (rt : Rt) (a c cd d : Addr) (i : InstObj) (clsObj : ClassObj)
    (attr : String) (hp : PlainInst rt a c cd d i clsObj) :
    userLookup (.ref c) attr rt = .ok none rt := by
  rcases hp.hClsDictEmpty with ⟨ver, hcd⟩
  simp [userLookup, userLookup.go, mroOf, getObj, hp.hClsObj, hp.hMro, hp.hClsDict,
    dictGetStr_empty_dict rt cd ver attr hcd, bind, EStateM.bind, pure, EStateM.pure]

theorem typeLookup_plainInst_none (rt : Rt) (a c cd d : Addr) (i : InstObj) (clsObj : ClassObj)
    (attr : String) (hp : PlainInst rt a c cd d i clsObj)
    (hno : (methodNames "object").contains attr = false) :
    typeLookup (.ref c) attr rt = .ok none rt := by
  rcases hp.hClsDictEmpty with ⟨ver, hcd⟩
  have hnm : attr ∉ methodNames "object" := by simpa [List.contains_iff_mem] using hno
  simp [typeLookup, typeLookup.go, mroOf, getObj, hp.hClsObj, hp.hMro, hp.hClsDict,
    dictGetStr_empty_dict rt cd ver attr hcd, builtinOwnAttr, hnm,
    bind, EStateM.bind, pure, EStateM.pure]

theorem typeLookup_plainInst_obj (rt : Rt) (a c cd d : Addr) (i : InstObj) (clsObj : ClassObj)
    (attr : String) (hp : PlainInst rt a c cd d i clsObj)
    (hyes : (methodNames "object").contains attr = true) :
    typeLookup (.ref c) attr rt = .ok (some (.methDescr "object" attr)) rt := by
  rcases hp.hClsDictEmpty with ⟨ver, hcd⟩
  have hmem : attr ∈ methodNames "object" := by simpa [List.contains_iff_mem] using hyes
  simp [typeLookup, typeLookup.go, mroOf, getObj, hp.hClsObj, hp.hMro, hp.hClsDict,
    dictGetStr_empty_dict rt cd ver attr hcd, builtinOwnAttr, hmem,
    bind, EStateM.bind, pure, EStateM.pure]

theorem typeLookup_module_none (rt : Rt) (attr : String)
    (hno : (methodNames "object").contains attr = false) :
    typeLookup (.cls "module") attr rt = .ok none rt := by
  have hnm : attr ∉ methodNames "object" := by simpa [List.contains_iff_mem] using hno
  have hmod : builtinOwnAttr "module" attr = none := rfl
  have hobj : builtinOwnAttr "object" attr = none := by simp [builtinOwnAttr, hnm]
  simp [typeLookup, typeLookup.go, mroOf, builtinMro, isBuiltinExcName, excBase,
    hmod, hobj, bind, EStateM.bind, pure, EStateM.pure]

theorem userLookup_module_none (rt : Rt) (attr : String) :
    userLookup (.cls "module") attr rt = .ok none rt := by
  simp [userLookup, userLookup.go, mroOf, builtinMro, isBuiltinExcName, excBase,
    bind, EStateM.bind, pure, EStateM.pure]

/-! ### 3. Unified `ObjModel`-Free Heap & Operation Predicates + Soundness -/

/-- Concrete heap-backed attribute read on either a `PlainInst` or a `.module`. -/
def ConcreteAttrRead (rt : Rt) (o : Val) (name : String) (v : Val) : Prop :=
  (∃ a c cd d i clsObj,
    o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    name ≠ "__class__" ∧ name ≠ "__dict__" ∧
    (methodNames "object").contains name = false ∧
    dictGetStr (.ref d) name rt = .ok (some v) rt) ∨
  (∃ a mname d,
    o = .ref a ∧ rt.heap[a]? = some (.module mname d) ∧
    name ≠ "__class__" ∧
    dictGetStr (.ref d) name rt = .ok (some v) rt)

theorem getAttrImpl_of_read (om : ObjModel) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (v : Val)
    (h : ConcreteAttrRead rt o name v) :
    getAttrImpl om ctx o name rt = .ok v rt := by
  rcases h with ⟨a, c, cd, d, i, clsObj, rfl, hp, hnc, hnd, hno, hget⟩ |
                ⟨a, mname, d, rfl, hmod, hnc, hget⟩
  · have hcls_beq : (name == "__class__") = false := by simp [hnc]
    have hdict_beq : (name == "__dict__") = false := by simp [hnd]
    simp [getAttrImpl, hcls_beq, hdict_beq, getObj, hp.hInst, excAttr, isExcInstance, hp.hNoExc,
      isType, typeOf, hp.hClsRef, userLookup_plainInst rt a c cd d i clsObj _ hp,
      genericGetAttr, typeLookup_plainInst_none rt a c cd d i clsObj name hp hno,
      hp.hClsObj, hp.hNoSlots, hp.hDictRef, hget,
      bind, EStateM.bind, pure, EStateM.pure]
  · have hcls_beq : (name == "__class__") = false := by simp [hnc]
    simp [getAttrImpl, hcls_beq, getObj, hmod, hget, bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOM_getAttr_of_read (P : Program) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (v : Val)
    (h : ConcreteAttrRead rt o name v) :
    (concreteOM P).getAttr ctx o name rt = .ok v rt :=
  getAttrImpl_of_read (mkOM P 23) ctx rt o name v h

theorem concreteOMExt_getAttr_of_read (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (o : Val) (name : String) (v : Val)
    (h : ConcreteAttrRead rt o name v) :
    (concreteOMExt P ext).getAttr ctx o name rt = .ok v rt :=
  concreteOM_getAttr_of_read P ctx rt o name v h

/-- Concrete heap-backed method lookup returning `(fn, .null)` on a `PlainInst` or `.module`. -/
def ConcreteMethodRead (rt : Rt) (o : Val) (name : String) (fn : Val) : Prop :=
  (∃ a c cd d i clsObj,
    o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    name ≠ "__class__" ∧ name ≠ "__dict__" ∧
    dictGetStr (.ref d) name rt = .ok (some fn) rt) ∨
  (∃ a mname d,
    o = .ref a ∧ rt.heap[a]? = some (.module mname d) ∧
    name ≠ "__class__" ∧
    (methodNames "object").contains name = false ∧
    dictGetStr (.ref d) name rt = .ok (some fn) rt)

theorem concreteOM_getMethod_of_read (P : Program) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (fn : Val)
    (h : ConcreteMethodRead rt o name fn) :
    (concreteOM P).getMethod ctx o name rt = .ok (fn, .null) rt := by
  show getMethodImpl (mkOM P 23) ctx o name rt = .ok (fn, .null) rt
  rcases h with ⟨a, c, cd, d, i, clsObj, rfl, hp, hnc, hnd, hget⟩ |
                ⟨a, mname, d, rfl, hmod, hnc, hno, hget⟩
  · by_cases hobj : (methodNames "object").contains name = true
    · simp [getMethodImpl, typeOf, getObj, hp.hInst, hp.hClsRef, isType,
        userLookup_plainInst rt a c cd d i clsObj "__getattribute__" hp,
        typeLookup_plainInst_obj rt a c cd d i clsObj name hp hobj,
        hp.hDictRef, hget, bind, EStateM.bind, pure, EStateM.pure]
    · have hno : (methodNames "object").contains name = false := by
        cases hc : (methodNames "object").contains name <;> simp_all
      have hga : (mkOM P 23).getAttr ctx (.ref a) name rt = .ok fn rt :=
        getAttrImpl_of_read (mkOM P 22) ctx rt (.ref a) name fn
          (Or.inl ⟨a, c, cd, d, i, clsObj, rfl, hp, hnc, hnd, hno, hget⟩)
      simp [getMethodImpl, typeOf, getObj, hp.hInst, hp.hClsRef, isType,
        userLookup_plainInst rt a c cd d i clsObj "__getattribute__" hp,
        typeLookup_plainInst_none rt a c cd d i clsObj name hp hno,
        hga, bind, EStateM.bind, pure, EStateM.pure]
  · have hga : (mkOM P 23).getAttr ctx (.ref a) name rt = .ok fn rt :=
      getAttrImpl_of_read (mkOM P 22) ctx rt (.ref a) name fn
        (Or.inr ⟨a, mname, d, rfl, hmod, hnc, hget⟩)
    simp [getMethodImpl, typeOf, getObj, hmod, isType,
      userLookup_module_none rt "__getattribute__",
      typeLookup_module_none rt name hno,
      hga, bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOMExt_getMethod_of_read (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (o : Val) (name : String) (fn : Val)
    (h : ConcreteMethodRead rt o name fn) :
    (concreteOMExt P ext).getMethod ctx o name rt = .ok (fn, .null) rt :=
  concreteOM_getMethod_of_read P ctx rt o name fn h

/-- Concrete heap-backed attribute write on a `PlainInst`. -/
def ConcreteAttrWrite (rt rt' : Rt) (o : Val) (name : String) (v : Val) : Prop :=
  ∃ a c cd d i clsObj,
    o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    (methodNames "object").contains name = false ∧
    v ≠ .null ∧
    dictSetStr (.ref d) name v rt = .ok () rt'

theorem concreteOM_setAttr_of_write (P : Program) (ctx : Ctx) (rt rt' : Rt)
    (o : Val) (name : String) (v : Val)
    (h : ConcreteAttrWrite rt rt' o name v) :
    (concreteOM P).setAttr ctx o name v rt = .ok () rt' := by
  rcases h with ⟨a, c, cd, d, i, clsObj, rfl, hp, hno, hnn, hset⟩
  have hv_beq : (v == .null) = false := by simp [hnn]
  show setAttrImpl (mkOM P 23) ctx (.ref a) name v rt = .ok () rt'
  simp [setAttrImpl, typeOf, getObj, hp.hInst, hp.hClsRef, hv_beq,
    userLookup_plainInst rt a c cd d i clsObj "__setattr__" hp,
    typeLookup_plainInst_none rt a c cd d i clsObj name hp hno,
    hp.hClsObj, hp.hNoSlots, hp.hHasDict, instDict, hp.hDictRef, hset,
    bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOMExt_setAttr_of_write (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt rt' : Rt) (o : Val) (name : String) (v : Val)
    (h : ConcreteAttrWrite rt rt' o name v) :
    (concreteOMExt P ext).setAttr ctx o name v rt = .ok () rt' :=
  concreteOM_setAttr_of_write P ctx rt rt' o name v h

/-- Concrete host / C-extension call specification backed by `HostExt`. -/
def ConcreteExtCall (ext : HostExt) (f : Val) (args : List Val) (kw : List String)
    (rt rt' : Rt) (res : Val) : Prop :=
  ∃ fnName, f = .builtin fnName ∧ ext fnName args kw rt = .ok (res, rt')

theorem concreteExtCall_methodParts {ext : HostExt} {f : Val} {args : List Val} {kw : List String}
    {rt rt' : Rt} {res : Val} (h : ConcreteExtCall ext f args kw rt rt' res) (rt0 : Rt) :
    methodParts f rt0 = .ok none rt0 := by
  rcases h with ⟨fnName, rfl, _⟩
  rfl

theorem concreteExtCall_isFunction {ext : HostExt} {f : Val} {args : List Val} {kw : List String}
    {rt rt' : Rt} {res : Val} (h : ConcreteExtCall ext f args kw rt rt' res) (rt0 : Rt) :
    isFunction f rt0 = .ok false rt0 := by
  rcases h with ⟨fnName, rfl, _⟩
  rfl

theorem concreteOMExt_call_of_ext (P : Program) (ext : HostExt) (ctx : Ctx)
    {f : Val} {args : List Val} {kw : List String} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtCall ext f args kw rt rt' res) :
    (concreteOMExt P ext).call ctx f args kw rt = .ok res rt' := by
  rcases h with ⟨fnName, rfl, hext⟩
  simp [concreteOMExt, hext]

/-- Concrete heap-backed `loadGlobal` lookup over exact `globals` / `builtins` dicts. -/
def ConcreteGlobalRead (rt : Rt) (f : Frame) (name : String) (v : Val) : Prop :=
  (∃ g gd,
    f.globals = .ref g ∧ rt.heap[g]? = some (.dict gd) ∧
    dictGetStr (.ref g) name rt = .ok (some v) rt) ∨
  (∃ g gd b bd,
    f.globals = .ref g ∧ rt.heap[g]? = some (.dict gd) ∧
    dictGetStr (.ref g) name rt = .ok none rt ∧
    f.builtins = .ref b ∧ rt.heap[b]? = some (.dict bd) ∧
    dictGetStr (.ref b) name rt = .ok (some v) rt)

theorem concrete_loadGlobal_of_read (rt : Rt) (f : Frame) (name : String) (v : Val)
    (h : ConcreteGlobalRead rt f name v) :
    ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt →
      loadGlobal e name r = .ok v { r with rt := rt } := by
  intro e r hfg hfb hrt
  cases r with
  | mk fr rr =>
    dsimp at hfg hfb hrt
    subst hrt
    rcases h with ⟨g, gd, hgm, hgd, hget⟩ | ⟨g, gd, b, bd, hgm, hgd, hmiss, hbm, hbd, hget⟩
    · simp [loadGlobal, getFrame, optItem, isExactDict, getObj, liftM, monadLift,
        MonadLift.monadLift, RM.lift, hfg, hgm, hgd, hget,
        bind, EStateM.bind, pure, EStateM.pure]
    · simp [loadGlobal, getFrame, optItem, isExactDict, getObj, liftM, monadLift,
        MonadLift.monadLift, RM.lift, hfg, hfb, hgm, hgd, hmiss,
        hbm, hbd, hget, bind, EStateM.bind, pure, EStateM.pure]

/-- Concrete truthiness predicate for immediate values, builtin containers, and `PlainInst`. -/
def ConcreteTruthy (rt : Rt) (v : Val) (b : Bool) : Prop :=
  (v = .bool b) ∨
  (v = .none ∧ b = false) ∨
  (∃ i : Int, v = .int i ∧ (i != 0) = b) ∨
  (∃ s : String, v = .str s ∧ (s != "") = b) ∨
  (∃ a items, v = .ref a ∧ rt.heap[a]? = some (.list items) ∧ (items.size != 0) = b) ∨
  (∃ a items, v = .ref a ∧ rt.heap[a]? = some (.tuple items) ∧ (items.size != 0) = b) ∨
  (∃ a d, v = .ref a ∧ rt.heap[a]? = some (.dict d) ∧ (d.entries.size != 0) = b) ∨
  (∃ a c cd d i clsObj, v = .ref a ∧ PlainInst rt a c cd d i clsObj ∧ b = true)

theorem concreteOM_isTrue_of_truthy (P : Program) (ctx : Ctx) (rt : Rt) (v : Val) (b : Bool)
    (h : ConcreteTruthy rt v b) :
    (concreteOM P).isTrue ctx v rt = .ok b rt := by
  rcases h with rfl | ⟨rfl, rfl⟩ | ⟨i, rfl, rfl⟩ | ⟨s, rfl, rfl⟩ |
                ⟨a, items, rfl, ha, rfl⟩ | ⟨a, items, rfl, ha, rfl⟩ |
                ⟨a, d, rfl, ha, rfl⟩ | ⟨a, c, cd, d, i, clsObj, rfl, hp, rfl⟩
  · exact concrete_isTrue_bool P ctx b rt
  · exact concrete_isTrue_none P ctx rt
  · exact concrete_isTrue_int P ctx i rt
  · exact concrete_isTrue_str P ctx s rt
  · exact concrete_isTrue_list P ctx a items rt ha
  · show isTrueImpl (mkOM P 23) ctx (.ref a) rt = _
    simp [isTrueImpl, getObj, ha, bind, EStateM.bind, pure, EStateM.pure]
  · show isTrueImpl (mkOM P 23) ctx (.ref a) rt = _
    simp [isTrueImpl, getObj, ha, bind, EStateM.bind, pure, EStateM.pure]
  · show isTrueImpl (mkOM P 23) ctx (.ref a) rt = _
    simp [isTrueImpl, getObj, hp.hInst, hp.hClsRef,
      userLookup_plainInst rt a c cd d i clsObj "__bool__" hp,
      userLookup_plainInst rt a c cd d i clsObj "__len__" hp,
      hp.hBaseNull, bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOMExt_isTrue_of_truthy (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (v : Val) (b : Bool) (h : ConcreteTruthy rt v b) :
    (concreteOMExt P ext).isTrue ctx v rt = .ok b rt :=
  concreteOM_isTrue_of_truthy P ctx rt v b h

/-- Concrete binary-op predicate covering int/str/float ops and `nb = 26` subscript. -/
def ConcreteBinOp (rt : Rt) (nb : Nat) (l r res : Val) : Prop :=
  (∃ a b : Int, l = .int a ∧ r = .int b ∧
    ((nb = 0 ∨ nb = 13) ∧ res = .int (a + b) ∨
     (nb = 10 ∨ nb = 23) ∧ res = .int (a - b) ∨
     (nb = 5 ∨ nb = 18) ∧ res = .int (a * b) ∨
     (nb = 1 ∨ nb = 14) ∧ res = .int (intAnd a b) ∨
     (nb = 7 ∨ nb = 20) ∧ res = .int (intOr a b) ∨
     (nb = 12 ∨ nb = 25) ∧ res = .int (intXor a b))) ∨
  (∃ a b : String, l = .str a ∧ r = .str b ∧ (nb = 0 ∨ nb = 13) ∧ res = .str (a ++ b)) ∨
  (∃ a b : UInt64, l = .float a ∧ r = .float b ∧
    (nb = 0 ∧ res = .float (fadd a b) ∨
     nb = 10 ∧ res = .float (fsub a b) ∨
     nb = 5 ∧ res = .float (fmul a b))) ∨
  (nb = 26 ∧
    ((∃ (addr : Addr) (items : Array Val) (i : Nat), l = .ref addr ∧ r = .int i ∧
        rt.heap[addr]? = some (.list items) ∧ items[i]? = some res ∧ (i : Int) ≤ PyLean.ssizeMax) ∨
     (∃ (addr : Addr) (items : Array Val) (i : Nat), l = .ref addr ∧ r = .int i ∧
        rt.heap[addr]? = some (.tuple items) ∧ items[i]? = some res ∧ (i : Int) ≤ PyLean.ssizeMax) ∨
     (∃ (s : String) (i : Nat) (c : Char), l = .str s ∧ r = .int i ∧
        s.toList[i]? = some c ∧ (i : Int) ≤ PyLean.ssizeMax ∧ res = .str (String.singleton c))))

theorem concreteOM_binaryOp_of_op (P : Program) (ctx : Ctx) (rt : Rt) (nb : Nat) (l r res : Val)
    (h : ConcreteBinOp rt nb l r res) :
    (concreteOM P).binaryOp ctx nb l r rt = .ok res rt := by
  rcases h with ⟨a, b, rfl, rfl, hop⟩ | ⟨a, b, rfl, rfl, hnb, rfl⟩ |
                ⟨a, b, rfl, rfl, hop⟩ | ⟨rfl, hsub⟩
  · rcases hop with ⟨rfl | rfl, rfl⟩ | ⟨rfl | rfl, rfl⟩ | ⟨rfl | rfl, rfl⟩ |
                    ⟨rfl | rfl, rfl⟩ | ⟨rfl | rfl, rfl⟩ | ⟨rfl | rfl, rfl⟩
    · exact concrete_binaryOp_add_int P ctx a b rt
    · exact concrete_binaryOp_iadd_int P ctx a b rt
    · exact concrete_binaryOp_sub_int P ctx a b rt
    · exact concrete_binaryOp_isub_int P ctx a b rt
    · exact concrete_binaryOp_mul_int P ctx a b rt
    · exact concrete_binaryOp_imul_int P ctx a b rt
    · exact concrete_binaryOp_and_int P ctx a b rt
    · exact concrete_binaryOp_iand_int P ctx a b rt
    · exact concrete_binaryOp_or_int P ctx a b rt
    · exact concrete_binaryOp_ior_int P ctx a b rt
    · exact concrete_binaryOp_xor_int P ctx a b rt
    · exact concrete_binaryOp_ixor_int P ctx a b rt
  · exact (concreteOM_lawful P).add_str ctx nb a b rt hnb
  · rcases hop with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact concrete_binaryOp_add_float P ctx a b rt
    · exact concrete_binaryOp_sub_float P ctx a b rt
    · exact concrete_binaryOp_mul_float P ctx a b rt
  · rw [congrFun ((concreteOM_lawful P).subscr ctx l r) rt]
    rcases hsub with ⟨addr, items, i, rfl, rfl, ha, hv, hb⟩ |
                     ⟨addr, items, i, rfl, rfl, ha, hv, hb⟩ |
                     ⟨s, i, c, rfl, rfl, hc, hb, rfl⟩
    · exact concrete_getItem_list P ctx addr items i res rt ha hv hb
    · exact concrete_getItem_tuple P ctx addr items i res rt ha hv hb
    · exact concrete_getItem_str P ctx s i c rt hc hb

theorem concreteOMExt_binaryOp_of_op (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (nb : Nat) (l r res : Val) (h : ConcreteBinOp rt nb l r res) :
    (concreteOMExt P ext).binaryOp ctx nb l r rt = .ok res rt :=
  concreteOM_binaryOp_of_op P ctx rt nb l r res h

/-- Concrete comparison predicate for int comparisons and str equality/inequality. -/
def ConcreteCompare (arg : Nat) (l r res : Val) : Prop :=
  (arg >>> 5 < 6 ∧ ∃ a b : Int, l = .int a ∧ r = .int b ∧ res = .bool (cmpTable (arg >>> 5) a b)) ∨
  (arg >>> 5 = 2 ∧ ∃ a b : String, l = .str a ∧ r = .str b ∧ res = .bool (decide (a = b))) ∨
  (arg >>> 5 = 3 ∧ ∃ a b : String, l = .str a ∧ r = .str b ∧ res = .bool (decide (a ≠ b)))

theorem concreteOM_evalCompareOp_of_cmp (P : Program) (ctx : Ctx) (rt : Rt)
    (arg : Nat) (l r res : Val) (h : ConcreteCompare arg l r res) :
    evalCompareOp (concreteOM P) ctx arg l r rt = .ok res rt := by
  rcases h with ⟨hop, a, b, rfl, rfl, rfl⟩ | ⟨hop, a, b, rfl, rfl, rfl⟩ |
                ⟨hop, a, b, rfl, rfl, rfl⟩
  · exact concrete_evalCompareOp_int P ctx arg a b rt hop
  · exact concrete_evalCompareOp_str_eq P ctx arg a b rt hop
  · exact concrete_evalCompareOp_str_ne P ctx arg a b rt hop

theorem concreteOMExt_evalCompareOp_of_cmp (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (arg : Nat) (l r res : Val) (h : ConcreteCompare arg l r res) :
    evalCompareOp (concreteOMExt P ext) ctx arg l r rt = .ok res rt :=
  concreteOM_evalCompareOp_of_cmp P ctx rt arg l r res h

/-- Concrete integer negation predicate. -/
def ConcreteNeg (v res : Val) : Prop := ∃ a : Int, v = .int a ∧ res = .int (-a)

theorem concreteOM_negative_of_neg (P : Program) (ctx : Ctx) (rt : Rt) (v res : Val)
    (h : ConcreteNeg v res) :
    (concreteOM P).negative ctx v rt = .ok res rt := by
  rcases h with ⟨a, rfl, rfl⟩
  exact concrete_neg_int P ctx a rt

theorem concreteOMExt_negative_of_neg (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (v res : Val) (h : ConcreteNeg v res) :
    (concreteOMExt P ext).negative ctx v rt = .ok res rt :=
  concreteOM_negative_of_neg P ctx rt v res h

/-- Concrete integer bitwise-invert predicate. -/
def ConcreteInv (v res : Val) : Prop := ∃ a : Int, v = .int a ∧ res = .int (-a - 1)

theorem concreteOM_invert_of_inv (P : Program) (ctx : Ctx) (rt : Rt) (v res : Val)
    (h : ConcreteInv v res) :
    (concreteOM P).invert ctx v rt = .ok res rt := by
  rcases h with ⟨a, rfl, rfl⟩
  exact concrete_invert_int P ctx a rt

theorem concreteOMExt_invert_of_inv (P : Program) (ext : HostExt) (ctx : Ctx)
    (rt : Rt) (v res : Val) (h : ConcreteInv v res) :
    (concreteOMExt P ext).invert ctx v rt = .ok res rt :=
  concreteOM_invert_of_inv P ctx rt v res h

/-! ### 4. Registered Core Bridge Extension Properties -/

def extLawful_spec : Prop := ∀ (P : Program) (ext : HostExt), Lawful (concreteOMExt P ext)
theorem extLawful_thm : extLawful_spec := concreteOMExt_lawful

def extGetAttr_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (v : Val),
    ConcreteAttrRead rt o name v → (concreteOMExt P ext).getAttr ctx o name rt = .ok v rt
theorem extGetAttr_thm : extGetAttr_spec := concreteOMExt_getAttr_of_read

def extGetMethod_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (fn : Val),
    ConcreteMethodRead rt o name fn → (concreteOMExt P ext).getMethod ctx o name rt = .ok (fn, .null) rt
theorem extGetMethod_thm : extGetMethod_spec := concreteOMExt_getMethod_of_read

def extSetAttr_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (ctx : Ctx) (rt rt' : Rt) (o : Val) (name : String) (v : Val),
    ConcreteAttrWrite rt rt' o name v → (concreteOMExt P ext).setAttr ctx o name v rt = .ok () rt'
theorem extSetAttr_thm : extSetAttr_spec := concreteOMExt_setAttr_of_write

def extCall_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (ctx : Ctx) (f : Val) (args : List Val) (kw : List String)
    (rt rt' : Rt) (res : Val),
    ConcreteExtCall ext f args kw rt rt' res →
    (concreteOMExt P ext).call ctx f args kw rt = .ok res rt'
theorem extCall_thm : extCall_spec := fun P ext ctx _ _ _ _ _ _ h => concreteOMExt_call_of_ext P ext ctx h

def extLoadGlobal_spec : Prop :=
  ∀ (rt : Rt) (f : Frame) (name : String) (v : Val),
    ConcreteGlobalRead rt f name v →
    ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt →
      loadGlobal e name r = .ok v { r with rt := rt }
theorem extLoadGlobal_thm : extLoadGlobal_spec := concrete_loadGlobal_of_read

def entries : List Entry := [
  { id := "t2-bridge-ext-lawful"
    pyFile := "Objects/abstract.c"
    pyFns := ["concreteOMExt_lawful"]
    statement := "concreteOMExt preserves every Lawful builtin slot contract for all programs P and host tables ext"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt.lean"
    status := .proven
    prop := ``extLawful_spec
    thm := some ``extLawful_thm },
  { id := "t2-bridge-ext-getattr"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericGetAttr"]
    statement := "concreteOMExt.getAttr resolves dict-backed attributes on plain instances and modules without abstract om"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt.lean"
    status := .proven
    prop := ``extGetAttr_spec
    thm := some ``extGetAttr_thm },
  { id := "t2-bridge-ext-getmethod"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_GetMethodStackRef"]
    statement := "concreteOMExt.getMethod resolves dict-backed methods on plain instances and modules without abstract om"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt.lean"
    status := .proven
    prop := ``extGetMethod_spec
    thm := some ``extGetMethod_thm },
  { id := "t2-bridge-ext-setattr"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericSetAttr"]
    statement := "concreteOMExt.setAttr stores non-null attributes into plain instance dicts without abstract om"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt.lean"
    status := .proven
    prop := ``extSetAttr_spec
    thm := some ``extSetAttr_thm },
  { id := "t2-bridge-ext-call"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_Vectorcall"]
    statement := "concreteOMExt.call dispatches builtin/host-extension calls via HostExt without abstract om"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt.lean"
    status := .proven
    prop := ``extCall_spec
    thm := some ``extCall_thm },
  { id := "t2-bridge-ext-loadglobal"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyDict_LoadGlobal"]
    statement := "loadGlobal resolves keys from exact globals/builtins dicts on concrete heap states"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt.lean"
    status := .proven
    prop := ``extLoadGlobal_spec
    thm := some ``extLoadGlobal_thm }
]

end PyLean.Tier2.ConcreteBridgeExt
