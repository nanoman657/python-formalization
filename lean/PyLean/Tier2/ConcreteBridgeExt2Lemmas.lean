import PyLean.Tier2.ConcreteBridgeExt2Host
import PyLean.Tier2.ConcreteBridgeExt2Core

/-!
PyLean.Tier2.ConcreteBridgeExt2Lemmas — Concrete `.ok` / `.error` bridge lemmas for
`contains`, `getItem`, `setItem`, `delItem`, all 14 `HostExt2` extended ops,
`dictFromItems []`, and `isLazyImport` defaults.
-/

namespace PyLean.Tier2.ConcreteBridgeExt2

open PyLean.Bytecode
open PyLean.Bytecode.Proto
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge

/-! ### 1. `contains`, `getItem`, `setItem`, `delItem` (`.ok` and `.error`) -/

private theorem mkOM_hash_str (P : Program) (n : Nat) (ctx : Ctx) (k : String) (rt : Rt) :
    (mkOM P (n + 1)).hash ctx (.str k) rt = .ok (hashStr k) rt := rfl

private theorem dictContains_empty_str (P : Program) (n : Nat) (ctx : Ctx) (a ver : Nat) (k : String) (rt : Rt)
    (ha : rt.heap[a]? = some (.dict { entries := #[], version := ver })) :
    dictContains (mkOM P (n + 1)) ctx (.ref a) (.str k) rt = .ok false rt := by
  simp [dictContains, dictGet, hashFor, tryExc, mkOM_hash_str, dictFindLive, dictRestartFuel,
    dictProbeLive, getDict, getObj, ha, bind, EStateM.bind, pure, EStateM.pure]

/-- Concrete `contains` predicate covering strings, empty dict/list/tuple, and integer ranges. -/
def ConcreteContains (rt : Rt) (c item : Val) (b : Bool) : Prop :=
  (∃ s t : String, c = .str s ∧ item = .str t ∧ ((s.splitOn t).length > 1 || t == "") = b) ∨
  (∃ (a : Addr) (ver : Nat) (k : String), c = .ref a ∧ item = .str k ∧
    rt.heap[a]? = some (.dict { entries := #[], version := ver }) ∧ b = false) ∨
  (∃ a, c = .ref a ∧ rt.heap[a]? = some (.list #[]) ∧ b = false) ∨
  (∃ a, c = .ref a ∧ rt.heap[a]? = some (.tuple #[]) ∧ b = false) ∨
  (∃ (a : Addr) (start stop step len : Int) (i : Int), c = .ref a ∧ item = .int i ∧
    rt.heap[a]? = some (.range start stop step len) ∧
    (if len == 0 then false
     else if step > 0 then start ≤ i && i < stop && (i - start) % step == 0
     else stop < i && i ≤ start && (start - i) % step == 0) = b)

theorem concreteOMExt2_contains_of_mem (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (c item : Val) (b : Bool) (h : ConcreteContains rt c item b) :
    (concreteOMExt2 P ext).contains ctx c item rt = .ok b rt := by
  show containsImpl (mkOM P 23) ctx c item rt = .ok b rt
  rcases h with ⟨s, t, rfl, rfl, rfl⟩ | ⟨a, ver, k, rfl, rfl, ha, rfl⟩ |
                ⟨a, rfl, ha, rfl⟩ | ⟨a, rfl, ha, rfl⟩ |
                ⟨a, start, stop, step, len, i, rfl, rfl, ha, rfl⟩
  · rfl
  · simp [containsImpl, getObj, ha, dictContains_empty_str P 22 ctx a ver k rt ha,
      bind, EStateM.bind]
  · simp [containsImpl, getObj, ha, bind, EStateM.bind, pure, EStateM.pure]
  · simp [containsImpl, getObj, ha, bind, EStateM.bind, pure, EStateM.pure]
  · simp only [containsImpl, getObj, ha, intOf, bind, EStateM.bind, pure]
    by_cases hl : len = 0
    · simp [hl, EStateM.pure]
    · simp [hl]; split <;> rfl

/-- Concrete `TypeError` predicate for `contains` on strings or `None`. -/
def ConcreteContainsErr (rt rt' : Rt) (c item ev : Val) : Prop :=
  (∃ s : String, c = .str s ∧ item = .none ∧
    typeError (α := Bool) "'in <string>' requires string as left operand, not NoneType" rt = .error (.exc ev) rt') ∨
  (∃ (s : String) (i : Int), c = .str s ∧ item = .int i ∧
    typeError (α := Bool) "'in <string>' requires string as left operand, not int" rt = .error (.exc ev) rt') ∨
  (c = .none ∧
    typeError (α := Bool) "argument of type 'NoneType' is not a container or iterable" rt = .error (.exc ev) rt')

private theorem toStr_append (a b : String) : toString a ++ toString b = toString (a ++ b) := rfl
private theorem toStr_eq (s : String) : toString s = s := rfl

theorem concreteOMExt2_contains_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (c item ev : Val) (h : ConcreteContainsErr rt rt' c item ev) :
    (concreteOMExt2 P ext).contains ctx c item rt = .error (.exc ev) rt' := by
  show containsImpl (mkOM P 23) ctx c item rt = .error (.exc ev) rt'
  rcases h with ⟨s, rfl, rfl, herr⟩ | ⟨s, i, rfl, rfl, herr⟩ | ⟨rfl, herr⟩ <;>
    (simp [containsImpl, tpName, typeOf, immType, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
     simpa [toStr_eq, String.append_assoc, toStr_append] using herr)

/-- Concrete `getItem` predicate for list, tuple, and string indexing. -/
def ConcreteGetItem (rt : Rt) (c k res : Val) : Prop :=
  (∃ (a : Addr) (items : Array Val) (i : Nat), c = .ref a ∧ k = .int i ∧
    rt.heap[a]? = some (.list items) ∧ items[i]? = some res ∧ (i : Int) ≤ PyLean.ssizeMax) ∨
  (∃ (a : Addr) (items : Array Val) (i : Nat), c = .ref a ∧ k = .int i ∧
    rt.heap[a]? = some (.tuple items) ∧ items[i]? = some res ∧ (i : Int) ≤ PyLean.ssizeMax) ∨
  (∃ (s : String) (i : Nat) (ch : Char), c = .str s ∧ k = .int i ∧
    s.toList[i]? = some ch ∧ (i : Int) ≤ PyLean.ssizeMax ∧ res = .str (String.singleton ch))

theorem concreteOMExt2_getItem_of_get (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (c k res : Val) (h : ConcreteGetItem rt c k res) :
    (concreteOMExt2 P ext).getItem ctx c k rt = .ok res rt := by
  rcases h with ⟨a, items, i, rfl, rfl, ha, hv, hb⟩ |
                ⟨a, items, i, rfl, rfl, ha, hv, hb⟩ |
                ⟨s, i, ch, rfl, rfl, hc, hb, rfl⟩
  · exact concrete_getItem_list P ctx a items i res rt ha hv hb
  · exact concrete_getItem_tuple P ctx a items i res rt ha hv hb
  · exact concrete_getItem_str P ctx s i ch rt hc hb

/-- Concrete `TypeError` predicate for `getItem` on `None`. -/
def ConcreteGetItemErr (rt rt' : Rt) (c k ev : Val) : Prop :=
  c = .none ∧ typeError (α := Val) "'NoneType' object is not subscriptable" rt = .error (.exc ev) rt'

theorem concreteOMExt2_getItem_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (c k ev : Val) (h : ConcreteGetItemErr rt rt' c k ev) :
    (concreteOMExt2 P ext).getItem ctx c k rt = .error (.exc ev) rt' := by
  rcases h with ⟨rfl, herr⟩
  show getItemImpl (mkOM P 23) ctx .none k rt = .error (.exc ev) rt'
  simp [getItemImpl, typeOf, immType, userLookup_cls, payload, isType, tpName, typeNameOf,
    bind, EStateM.bind, pure, EStateM.pure]
  simpa [toStr_eq, String.append_assoc, toStr_append] using herr

/-- Concrete `setItem` predicate for in-bounds list element assignment. -/
def ConcreteSetItem (rt rt' : Rt) (c k v : Val) : Prop :=
  ∃ (a : Addr) (items : Array Val) (i : Int),
    c = .ref a ∧ k = .int i ∧ rt.heap[a]? = some (.list items) ∧
    0 ≤ (if i < 0 then i + items.size else i) ∧
    (if i < 0 then i + items.size else i) < items.size ∧
    PyLean.ssizeMin ≤ i ∧ i ≤ PyLean.ssizeMax ∧
    rt' = { rt with heap := rt.heap.setIfInBounds a (.list (items.setIfInBounds (if i < 0 then i + items.size else i).toNat v)) }

theorem concreteOMExt2_setItem_of_set (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (c k v : Val) (h : ConcreteSetItem rt rt' c k v) :
    (concreteOMExt2 P ext).setItem ctx c k v rt = .ok () rt' := by
  rcases h with ⟨a, items, i, rfl, rfl, ha, h0, hlt, hb1, hb2, rfl⟩
  exact concrete_store_list P ctx a items i v rt ha h0 hlt hb1 hb2

/-- Concrete `TypeError` predicate for `setItem` on `None` or a tuple. -/
def ConcreteSetItemErr (rt rt' : Rt) (c k v ev : Val) : Prop :=
  (c = .none ∧
    typeError (α := Unit) "'NoneType' object does not support item assignment" rt = .error (.exc ev) rt') ∨
  (∃ a items, c = .ref a ∧ rt.heap[a]? = some (.tuple items) ∧
    typeError (α := Unit) "'tuple' object does not support item assignment" rt = .error (.exc ev) rt')

theorem concreteOMExt2_setItem_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (c k v ev : Val) (h : ConcreteSetItemErr rt rt' c k v ev) :
    (concreteOMExt2 P ext).setItem ctx c k v rt = .error (.exc ev) rt' := by
  show setItemImpl (mkOM P 23) ctx c k v rt = .error (.exc ev) rt'
  rcases h with ⟨rfl, herr⟩ | ⟨a, items, rfl, ha, herr⟩
  · simp [setItemImpl, tpName, typeOf, immType, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
    simpa [toStr_eq, String.append_assoc, toStr_append] using herr
  · simp [setItemImpl, getObj, ha, callDunder, typeOf, userLookup_cls, tpName, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
    simpa [toStr_eq, String.append_assoc, toStr_append] using herr

/-- Concrete `delItem` predicate for in-bounds list element deletion. -/
def ConcreteDelItem (rt rt' : Rt) (c k : Val) : Prop :=
  ∃ (a : Addr) (items : Array Val) (i : Int),
    c = .ref a ∧ k = .int i ∧ rt.heap[a]? = some (.list items) ∧
    0 ≤ (if i < 0 then i + items.size else i) ∧
    (if i < 0 then i + items.size else i) < items.size ∧
    PyLean.ssizeMin ≤ i ∧ i ≤ PyLean.ssizeMax ∧
    rt' = { rt with heap := rt.heap.setIfInBounds a (.list (items.eraseIdxIfInBounds (if i < 0 then i + items.size else i).toNat)) }

theorem concreteOMExt2_delItem_of_del (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (c k : Val) (h : ConcreteDelItem rt rt' c k) :
    (concreteOMExt2 P ext).delItem ctx c k rt = .ok () rt' := by
  rcases h with ⟨a, items, i, rfl, rfl, ha, h0, hlt, hb1, hb2, rfl⟩
  have hb1' : ¬ i > PyLean.ssizeMax := by omega
  have hb2' : ¬ i < PyLean.ssizeMin := by omega
  have hn0 : ¬ (if i < 0 then i + items.size else i) < 0 := by omega
  have hnle : ¬ (if i < 0 then i + items.size else i) ≥ items.size := by omega
  show delItemImpl (mkOM P 23) ctx (.ref a) (.int i) rt = _
  simp [delItemImpl, getObj, ha, asIndex, indexSsize, hb1', hb2', hn0, hnle, setObj,
    bind, EStateM.bind, pure, EStateM.pure]

/-- Concrete `TypeError` / `KeyError` predicate for `delItem` on `None`, tuple, or empty dict. -/
def ConcreteDelItemErr (rt rt' : Rt) (c k ev : Val) : Prop :=
  (c = .none ∧
    typeError (α := Unit) "'NoneType' object doesn't support item deletion" rt = .error (.exc ev) rt') ∨
  (∃ a items, c = .ref a ∧ rt.heap[a]? = some (.tuple items) ∧
    typeError (α := Unit) "'tuple' object doesn't support item deletion" rt = .error (.exc ev) rt') ∨
  (∃ (a : Addr) (ver : Nat) (s : String), c = .ref a ∧ k = .str s ∧
    rt.heap[a]? = some (.dict { entries := #[], version := ver }) ∧
    ((do raiseVal (← newExc (.cls "KeyError") [.str s])) : RM Unit) rt = .error (.exc ev) rt')

theorem concreteOMExt2_delItem_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (c k ev : Val) (h : ConcreteDelItemErr rt rt' c k ev) :
    (concreteOMExt2 P ext).delItem ctx c k rt = .error (.exc ev) rt' := by
  show delItemImpl (mkOM P 23) ctx c k rt = .error (.exc ev) rt'
  rcases h with ⟨rfl, herr⟩ | ⟨a, items, rfl, ha, herr⟩ | ⟨a, ver, s, rfl, rfl, ha, herr⟩
  · simp [delItemImpl, tpName, typeOf, immType, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
    simpa [toStr_eq, String.append_assoc, toStr_append] using herr
  · simp [delItemImpl, getObj, ha, callDunder, typeOf, userLookup_cls, tpName, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
    simpa [toStr_eq, String.append_assoc, toStr_append] using herr
  · simp only [delItemImpl, getObj, ha, hashFor, tryExc, mkOM_hash_str, dictFind,
      bind, EStateM.bind, pure, EStateM.pure, Array.size_empty, List.length_nil]
    exact herr

/-! ### 2. `HostExt2`-Backed Ops (`.ok` and `.error`) -/

def ConcreteExtCall2 (ext : HostExt2) (f : Val) (args : List Val) (kw : List String)
    (rt rt' : Rt) (res : Val) : Prop :=
  ∃ fnName, f = .builtin fnName ∧ ext.call fnName args kw rt = some (.ok res rt')

def ConcreteExtCall2Err (ext : HostExt2) (f : Val) (args : List Val) (kw : List String)
    (rt rt' : Rt) (ev : Val) : Prop :=
  ∃ fnName, f = .builtin fnName ∧ ext.call fnName args kw rt = some (.error (.exc ev) rt')

theorem concreteExtCall2_methodParts {ext : HostExt2} {f : Val} {args : List Val}
    {kw : List String} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtCall2 ext f args kw rt rt' res) (rt0 : Rt) :
    methodParts f rt0 = .ok none rt0 := by
  rcases h with ⟨_, rfl, _⟩; rfl

theorem concreteExtCall2_isFunction {ext : HostExt2} {f : Val} {args : List Val}
    {kw : List String} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtCall2 ext f args kw rt rt' res) (rt0 : Rt) :
    isFunction f rt0 = .ok false rt0 := by
  rcases h with ⟨_, rfl, _⟩; rfl

theorem concreteExtCall2Err_methodParts {ext : HostExt2} {f : Val} {args : List Val}
    {kw : List String} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtCall2Err ext f args kw rt rt' ev) (rt0 : Rt) :
    methodParts f rt0 = .ok none rt0 := by
  rcases h with ⟨_, rfl, _⟩; rfl

theorem concreteExtCall2Err_isFunction {ext : HostExt2} {f : Val} {args : List Val}
    {kw : List String} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtCall2Err ext f args kw rt rt' ev) (rt0 : Rt) :
    isFunction f rt0 = .ok false rt0 := by
  rcases h with ⟨_, rfl, _⟩; rfl

theorem concreteOMExt2_call_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {f : Val} {args : List Val} {kw : List String} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtCall2 ext f args kw rt rt' res) :
    (concreteOMExt2 P ext).call ctx f args kw rt = .ok res rt' := by
  rcases h with ⟨_, rfl, hext⟩; simp [concreteOMExt2, hext]

theorem concreteOMExt2_call_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {f : Val} {args : List Val} {kw : List String} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtCall2Err ext f args kw rt rt' ev) :
    (concreteOMExt2 P ext).call ctx f args kw rt = .error (.exc ev) rt' := by
  rcases h with ⟨_, rfl, hext⟩; simp [concreteOMExt2, hext]

def ConcreteExtCallDict (ext : HostExt2) (f args kw : Val) (rt rt' : Rt) (res : Val) : Prop :=
  ext.callDict f args kw rt = some (.ok res rt')
def ConcreteExtCallDictErr (ext : HostExt2) (f args kw : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.callDict f args kw rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_callDict_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {f args kw : Val} {rt rt' : Rt} {res : Val} (h : ConcreteExtCallDict ext f args kw rt rt' res) :
    (concreteOMExt2 P ext).callDict ctx f args kw rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtCallDict] at h ⊢; simp [h]
theorem concreteOMExt2_callDict_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {f args kw : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtCallDictErr ext f args kw rt rt' ev) :
    (concreteOMExt2 P ext).callDict ctx f args kw rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtCallDictErr] at h ⊢; simp [h]

def ConcreteExtImportName (ext : HostExt2) (fr : Frame) (n : String) (fl lv : Val)
    (rt rt' : Rt) (res : Val) : Prop := ext.importName fr n fl lv rt = some (.ok res rt')
def ConcreteExtImportNameErr (ext : HostExt2) (fr : Frame) (n : String) (fl lv : Val)
    (rt rt' : Rt) (ev : Val) : Prop := ext.importName fr n fl lv rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_importName_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {fr : Frame} {n : String} {fl lv : Val} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtImportName ext fr n fl lv rt rt' res) :
    (concreteOMExt2 P ext).importName ctx fr n fl lv rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtImportName] at h ⊢; simp [h]
theorem concreteOMExt2_importName_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {fr : Frame} {n : String} {fl lv : Val} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtImportNameErr ext fr n fl lv rt rt' ev) :
    (concreteOMExt2 P ext).importName ctx fr n fl lv rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtImportNameErr] at h ⊢; simp [h]

def ConcreteExtImportFrom (ext : HostExt2) (m : Val) (n : String) (rt rt' : Rt) (res : Val) : Prop :=
  ext.importFrom m n rt = some (.ok res rt')
def ConcreteExtImportFromErr (ext : HostExt2) (m : Val) (n : String) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.importFrom m n rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_importFrom_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {m : Val} {n : String} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtImportFrom ext m n rt rt' res) :
    (concreteOMExt2 P ext).importFrom ctx m n rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtImportFrom] at h ⊢; simp [h]
theorem concreteOMExt2_importFrom_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {m : Val} {n : String} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtImportFromErr ext m n rt rt' ev) :
    (concreteOMExt2 P ext).importFrom ctx m n rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtImportFromErr] at h ⊢; simp [h]

def ConcreteExtIsLazyImport (ext : HostExt2) (v : Val) (rt rt' : Rt) (b : Bool) : Prop :=
  ext.isLazyImport v rt = some (.ok b rt')
def ConcreteExtIsLazyImportErr (ext : HostExt2) (v : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.isLazyImport v rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_isLazyImport_of_ext (P : Program) (ext : HostExt2)
    {v : Val} {rt rt' : Rt} {b : Bool} (h : ConcreteExtIsLazyImport ext v rt rt' b) :
    (concreteOMExt2 P ext).isLazyImport v rt = .ok b rt' := by
  simp [concreteOMExt2, ConcreteExtIsLazyImport] at h ⊢; simp [h]
theorem concreteOMExt2_isLazyImport_of_err (P : Program) (ext : HostExt2)
    {v : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtIsLazyImportErr ext v rt rt' ev) :
    (concreteOMExt2 P ext).isLazyImport v rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtIsLazyImportErr] at h ⊢; simp [h]
theorem concreteOMExt2_isLazyImport_none_false (P : Program) (ext : HostExt2) (v : Val) (rt : Rt)
    (h : ext.isLazyImport v rt = none) :
    (concreteOMExt2 P ext).isLazyImport v rt = .ok false rt := by
  simp [concreteOMExt2, h]; rfl

def ConcreteExtFormat (ext : HostExt2) (v spec : Val) (rt rt' : Rt) (res : Val) : Prop :=
  ext.format v spec rt = some (.ok res rt')
def ConcreteExtFormatErr (ext : HostExt2) (v spec : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.format v spec rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_format_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {v spec : Val} {rt rt' : Rt} {res : Val} (h : ConcreteExtFormat ext v spec rt rt' res) :
    (concreteOMExt2 P ext).format ctx v spec rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtFormat] at h ⊢; simp [h]
theorem concreteOMExt2_format_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {v spec : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtFormatErr ext v spec rt rt' ev) :
    (concreteOMExt2 P ext).format ctx v spec rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtFormatErr] at h ⊢; simp [h]

def ConcreteExtRepr (ext : HostExt2) (v : Val) (rt rt' : Rt) (res : Val) : Prop :=
  ext.repr v rt = some (.ok res rt')
def ConcreteExtReprErr (ext : HostExt2) (v : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.repr v rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_repr_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {v : Val} {rt rt' : Rt} {res : Val} (h : ConcreteExtRepr ext v rt rt' res) :
    (concreteOMExt2 P ext).repr ctx v rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtRepr] at h ⊢; simp [h]
theorem concreteOMExt2_repr_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {v : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtReprErr ext v rt rt' ev) :
    (concreteOMExt2 P ext).repr ctx v rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtReprErr] at h ⊢; simp [h]

def ConcreteExtStr (ext : HostExt2) (v : Val) (rt rt' : Rt) (res : Val) : Prop :=
  ext.str v rt = some (.ok res rt')
def ConcreteExtStrErr (ext : HostExt2) (v : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.str v rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_str_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {v : Val} {rt rt' : Rt} {res : Val} (h : ConcreteExtStr ext v rt rt' res) :
    (concreteOMExt2 P ext).str ctx v rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtStr] at h ⊢; simp [h]
theorem concreteOMExt2_str_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {v : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtStrErr ext v rt rt' ev) :
    (concreteOMExt2 P ext).str ctx v rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtStrErr] at h ⊢; simp [h]

def ConcreteExtLookupSpecial (ext : HostExt2) (o : Val) (n : String)
    (rt rt' : Rt) (res : Option (Val × Val)) : Prop := ext.lookupSpecial o n rt = some (.ok res rt')
def ConcreteExtLookupSpecialErr (ext : HostExt2) (o : Val) (n : String)
    (rt rt' : Rt) (ev : Val) : Prop := ext.lookupSpecial o n rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_lookupSpecial_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {o : Val} {n : String} {rt rt' : Rt} {res : Option (Val × Val)}
    (h : ConcreteExtLookupSpecial ext o n rt rt' res) :
    (concreteOMExt2 P ext).lookupSpecial ctx o n rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtLookupSpecial] at h ⊢; simp [h]
theorem concreteOMExt2_lookupSpecial_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {o : Val} {n : String} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtLookupSpecialErr ext o n rt rt' ev) :
    (concreteOMExt2 P ext).lookupSpecial ctx o n rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtLookupSpecialErr] at h ⊢; simp [h]

def ConcreteExtDictMerge (ext : HostExt2) (d o : Val) (rt rt' : Rt) (res : Option Val) : Prop :=
  ext.dictMerge d o rt = some (.ok res rt')
def ConcreteExtDictMergeErr (ext : HostExt2) (d o : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.dictMerge d o rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_dictMerge_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {d o : Val} {rt rt' : Rt} {res : Option Val} (h : ConcreteExtDictMerge ext d o rt rt' res) :
    (concreteOMExt2 P ext).dictMerge ctx d o rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtDictMerge] at h ⊢; simp [h]
theorem concreteOMExt2_dictMerge_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {d o : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtDictMergeErr ext d o rt rt' ev) :
    (concreteOMExt2 P ext).dictMerge ctx d o rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtDictMergeErr] at h ⊢; simp [h]

def ConcreteExtDictUpdate (ext : HostExt2) (d o : Val) (rt rt' : Rt) : Prop :=
  ext.dictUpdate d o rt = some (.ok () rt')
def ConcreteExtDictUpdateErr (ext : HostExt2) (d o : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.dictUpdate d o rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_dictUpdate_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {d o : Val} {rt rt' : Rt} (h : ConcreteExtDictUpdate ext d o rt rt') :
    (concreteOMExt2 P ext).dictUpdate ctx d o rt = .ok () rt' := by
  simp [concreteOMExt2, ConcreteExtDictUpdate] at h ⊢; simp [h]
theorem concreteOMExt2_dictUpdate_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {d o : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtDictUpdateErr ext d o rt rt' ev) :
    (concreteOMExt2 P ext).dictUpdate ctx d o rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtDictUpdateErr] at h ⊢; simp [h]

def ConcreteExtListExtend (ext : HostExt2) (l o : Val) (rt rt' : Rt) : Prop :=
  ext.listExtend l o rt = some (.ok () rt')
def ConcreteExtListExtendErr (ext : HostExt2) (l o : Val) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.listExtend l o rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_listExtend_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {l o : Val} {rt rt' : Rt} (h : ConcreteExtListExtend ext l o rt rt') :
    (concreteOMExt2 P ext).listExtend ctx l o rt = .ok () rt' := by
  simp [concreteOMExt2, ConcreteExtListExtend] at h ⊢; simp [h]
theorem concreteOMExt2_listExtend_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {l o : Val} {rt rt' : Rt} {ev : Val} (h : ConcreteExtListExtendErr ext l o rt rt' ev) :
    (concreteOMExt2 P ext).listExtend ctx l o rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtListExtendErr] at h ⊢; simp [h]

def ConcreteExtIntrinsic1 (ext : HostExt2) (fr : Frame) (n : Nat) (v : Val)
    (rt rt' : Rt) (res : Val) : Prop := ext.intrinsic1 fr n v rt = some (.ok res rt')
def ConcreteExtIntrinsic1Err (ext : HostExt2) (fr : Frame) (n : Nat) (v : Val)
    (rt rt' : Rt) (ev : Val) : Prop := ext.intrinsic1 fr n v rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_intrinsic1_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {fr : Frame} {n : Nat} {v : Val} {rt rt' : Rt} {res : Val}
    (h : ConcreteExtIntrinsic1 ext fr n v rt rt' res) :
    (concreteOMExt2 P ext).intrinsic1 ctx fr n v rt = .ok res rt' := by
  simp [concreteOMExt2, ConcreteExtIntrinsic1] at h ⊢; simp [h]
theorem concreteOMExt2_intrinsic1_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {fr : Frame} {n : Nat} {v : Val} {rt rt' : Rt} {ev : Val}
    (h : ConcreteExtIntrinsic1Err ext fr n v rt rt' ev) :
    (concreteOMExt2 P ext).intrinsic1 ctx fr n v rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtIntrinsic1Err] at h ⊢; simp [h]

def ConcreteExtDelAttr (ext : HostExt2) (o : Val) (n : String) (rt rt' : Rt) : Prop :=
  ext.delAttr o n rt = some (.ok () rt')
def ConcreteExtDelAttrErr (ext : HostExt2) (o : Val) (n : String) (rt rt' : Rt) (ev : Val) : Prop :=
  ext.delAttr o n rt = some (.error (.exc ev) rt')

theorem concreteOMExt2_delAttr_of_ext (P : Program) (ext : HostExt2) (ctx : Ctx)
    {o : Val} {n : String} {rt rt' : Rt} (h : ConcreteExtDelAttr ext o n rt rt') :
    (concreteOMExt2 P ext).delAttr ctx o n rt = .ok () rt' := by
  simp [concreteOMExt2, ConcreteExtDelAttr] at h ⊢; simp [h]
theorem concreteOMExt2_delAttr_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    {o : Val} {n : String} {rt rt' : Rt} {ev : Val} (h : ConcreteExtDelAttrErr ext o n rt rt' ev) :
    (concreteOMExt2 P ext).delAttr ctx o n rt = .error (.exc ev) rt' := by
  simp [concreteOMExt2, ConcreteExtDelAttrErr] at h ⊢; simp [h]

/-! ### 3. Pure Helper Lemmas -/

theorem concrete_dictFromItems_nil (e : Env) (d : Val) (rt : Rt) :
    dictFromItems e [] d rt = .ok () rt := rfl

end PyLean.Tier2.ConcreteBridgeExt2
