import PyLean.Tier2.ConcreteBridgeExt2Host

/-!
PyLean.Tier2.ConcreteBridgeExt2Core — Non-vacuous `.ok` and `.error` bridge lemmas for
`getAttr`, `getMethod`, `setAttr`, `loadGlobal`, `isTrue`, `binaryOp`, `evalCompareOp`,
`negative`, and `invert` over `concreteOMExt2 P ext`.
-/

namespace PyLean.Tier2.ConcreteBridgeExt2

open PyLean.Bytecode
open PyLean.Bytecode.Proto
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge
open PyLean.Tier2.ConcreteBridgeExt

/-! ### 1. `getAttr`, `getMethod`, `setAttr` (`.ok` and `.error`) -/

/-- Extended heap-backed attribute read: `ConcreteAttrRead` plus `__class__` and `__dict__`. -/
def ConcreteAttrRead2 (rt : Rt) (o : Val) (name : String) (v : Val) : Prop :=
  ConcreteAttrRead rt o name v ∨
  (∃ a c cd d i clsObj, o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    name = "__class__" ∧ v = .ref c) ∨
  (∃ a c cd d i clsObj, o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    name = "__dict__" ∧ v = .ref d) ∨
  (∃ a mname d, o = .ref a ∧ rt.heap[a]? = some (.module mname d) ∧
    name = "__class__" ∧ v = .cls "module")

theorem getAttrImpl_of_read2 (om : ObjModel) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (v : Val)
    (h : ConcreteAttrRead2 rt o name v) :
    getAttrImpl om ctx o name rt = .ok v rt := by
  rcases h with h1 | ⟨a, c, cd, d, i, clsObj, rfl, hp, rfl, rfl⟩ |
                ⟨a, c, cd, d, i, clsObj, rfl, hp, rfl, rfl⟩ |
                ⟨a, mname, d, rfl, hmod, rfl, rfl⟩
  · exact getAttrImpl_of_read om ctx rt o name v h1
  · simp [getAttrImpl, typeOf, getObj, hp.hInst, hp.hClsRef, bind, EStateM.bind, pure, EStateM.pure]
  · simp [getAttrImpl, getObj, hp.hInst, hp.hDictRef, bind, EStateM.bind, pure, EStateM.pure]
  · simp [getAttrImpl, typeOf, getObj, hmod, bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOMExt2_getAttr_of_read (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (o : Val) (name : String) (v : Val) (h : ConcreteAttrRead2 rt o name v) :
    (concreteOMExt2 P ext).getAttr ctx o name rt = .ok v rt :=
  getAttrImpl_of_read2 (mkOM P 23) ctx rt o name v h

/-- Concrete heap-backed `AttributeError` for missing attrs on a `PlainInst` or `.module`. -/
def ConcreteAttrErr (rt rt' : Rt) (o : Val) (name : String) (ev : Val) : Prop :=
  (∃ a c cd d i clsObj,
    o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    name ≠ "__class__" ∧ name ≠ "__dict__" ∧
    (methodNames "object").contains name = false ∧
    dictGetStr (.ref d) name rt = .ok none rt ∧
    raiseS (α := Val) "AttributeError" s!"'{clsObj.name}' object has no attribute '{name}'" rt = .error (.exc ev) rt') ∨
  (∃ a mname d,
    o = .ref a ∧ rt.heap[a]? = some (.module mname d) ∧
    name ≠ "__class__" ∧
    dictGetStr (.ref d) name rt = .ok none rt ∧
    raiseS (α := Val) "AttributeError" s!"module has no attribute '{name}'" rt = .error (.exc ev) rt')

private theorem toStr_append (a b : String) : toString a ++ toString b = toString (a ++ b) := rfl

private theorem toStr_eq (s : String) : toString s = s := rfl

private theorem raiseS_cast {α β : Type} {cls msg : String} {rt rt' : Rt} {ev : Val}
    (h : raiseS (α := α) cls msg rt = .error (.exc ev) rt') :
    raiseS (α := β) cls msg rt = .error (.exc ev) rt' := by
  simp only [raiseS, raiseVal, bind, EStateM.bind, throw, throwThe, MonadExceptOf.throw, EStateM.throw] at h ⊢
  cases h1 : newExc (.cls cls) [.str msg] rt with
  | error e s1 => simp [h1] at h ⊢; exact h
  | ok v s1 =>
    simp [h1] at h ⊢
    cases h2 : setObject v s1 with
    | error e s2 => simp [h2] at h ⊢; exact h
    | ok e s2 => simp [h2] at h ⊢; exact h

theorem getAttrImpl_of_err (om : ObjModel) (ctx : Ctx) (rt rt' : Rt)
    (o : Val) (name : String) (ev : Val) (h : ConcreteAttrErr rt rt' o name ev) :
    getAttrImpl om ctx o name rt = .error (.exc ev) rt' := by
  rcases h with ⟨a, c, cd, d, i, clsObj, rfl, hp, hnc, hnd, hno, hget, herr⟩ |
                ⟨a, mname, d, rfl, hmod, hnc, hget, herr⟩
  · have hcls_beq : (name == "__class__") = false := by simp [hnc]
    have hdict_beq : (name == "__dict__") = false := by simp [hnd]
    simp [getAttrImpl, hcls_beq, hdict_beq, getObj, hp.hInst, excAttr, isExcInstance, hp.hNoExc,
      isType, typeOf, hp.hClsRef, userLookup_plainInst rt a c cd d i clsObj _ hp,
      genericGetAttr, typeLookup_plainInst_none rt a c cd d i clsObj name hp hno,
      hp.hClsObj, hp.hNoSlots, hp.hDictRef, hget, noAttr, tpName, typeNameOf, herr,
      bind, EStateM.bind, pure, EStateM.pure]
  · have hcls_beq : (name == "__class__") = false := by simp [hnc]
    have hunit : raiseS (α := Unit) "AttributeError" s!"module has no attribute '{name}'" rt =
        .error (.exc ev) rt' := raiseS_cast herr
    simp only [getAttrImpl, hcls_beq, Bool.false_eq_true, ite_false, getObj, hmod, hget,
      bind, EStateM.bind, pure]
    simp only [hunit]

theorem concreteOMExt2_getAttr_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (o : Val) (name : String) (ev : Val) (h : ConcreteAttrErr rt rt' o name ev) :
    (concreteOMExt2 P ext).getAttr ctx o name rt = .error (.exc ev) rt' :=
  getAttrImpl_of_err (mkOM P 23) ctx rt rt' o name ev h

theorem concreteOMExt2_getMethod_of_read (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (o : Val) (name : String) (fn : Val) (h : ConcreteMethodRead rt o name fn) :
    (concreteOMExt2 P ext).getMethod ctx o name rt = .ok (fn, .null) rt :=
  concreteOM_getMethod_of_read P ctx rt o name fn h

/-- Concrete `AttributeError` from `getMethod` on a `PlainInst` or `.module`. -/
def ConcreteMethodErr (rt rt' : Rt) (o : Val) (name : String) (ev : Val) : Prop :=
  (∃ a c cd d i clsObj,
    o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    name ≠ "__class__" ∧ name ≠ "__dict__" ∧
    (methodNames "object").contains name = false ∧
    dictGetStr (.ref d) name rt = .ok none rt ∧
    raiseS (α := Val) "AttributeError" s!"'{clsObj.name}' object has no attribute '{name}'" rt = .error (.exc ev) rt') ∨
  (∃ a mname d,
    o = .ref a ∧ rt.heap[a]? = some (.module mname d) ∧
    name ≠ "__class__" ∧
    (methodNames "object").contains name = false ∧
    dictGetStr (.ref d) name rt = .ok none rt ∧
    raiseS (α := Val) "AttributeError" s!"module has no attribute '{name}'" rt = .error (.exc ev) rt')

theorem concreteOMExt2_getMethod_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (o : Val) (name : String) (ev : Val) (h : ConcreteMethodErr rt rt' o name ev) :
    (concreteOMExt2 P ext).getMethod ctx o name rt = .error (.exc ev) rt' := by
  show getMethodImpl (mkOM P 23) ctx o name rt = .error (.exc ev) rt'
  rcases h with ⟨a, c, cd, d, i, clsObj, rfl, hp, hnc, hnd, hno, hget, herr⟩ |
                ⟨a, mname, d, rfl, hmod, hnc, hno, hget, herr⟩
  · have hga : (mkOM P 23).getAttr ctx (.ref a) name rt = .error (.exc ev) rt' :=
      getAttrImpl_of_err (mkOM P 22) ctx rt rt' (.ref a) name ev
        (Or.inl ⟨a, c, cd, d, i, clsObj, rfl, hp, hnc, hnd, hno, hget, herr⟩)
    simp [getMethodImpl, typeOf, getObj, hp.hInst, hp.hClsRef, isType,
      userLookup_plainInst rt a c cd d i clsObj "__getattribute__" hp,
      typeLookup_plainInst_none rt a c cd d i clsObj name hp hno,
      hga, bind, EStateM.bind, pure, EStateM.pure]
  · have hga : (mkOM P 23).getAttr ctx (.ref a) name rt = .error (.exc ev) rt' :=
      getAttrImpl_of_err (mkOM P 22) ctx rt rt' (.ref a) name ev
        (Or.inr ⟨a, mname, d, rfl, hmod, hnc, hget, herr⟩)
    simp [getMethodImpl, typeOf, getObj, hmod, isType,
      userLookup_module_none rt "__getattribute__",
      typeLookup_module_none rt name hno,
      hga, bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOMExt2_setAttr_of_write (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (o : Val) (name : String) (v : Val) (h : ConcreteAttrWrite rt rt' o name v) :
    (concreteOMExt2 P ext).setAttr ctx o name v rt = .ok () rt' :=
  concreteOM_setAttr_of_write P ctx rt rt' o name v h

/-- Concrete `AttributeError` from `setAttr` on `None`, a `.module`, or deleting a missing attr on `PlainInst`. -/
def ConcreteAttrWriteErr (rt rt' : Rt) (o : Val) (name : String) (v ev : Val) : Prop :=
  (o = .none ∧
    raiseS (α := Unit) "AttributeError" s!"'NoneType' object has no attribute '{name}' and no __dict__ for setting new attributes" rt = .error (.exc ev) rt') ∨
  (∃ a mname d, o = .ref a ∧ rt.heap[a]? = some (.module mname d) ∧
    (methodNames "object").contains name = false ∧
    raiseS (α := Unit) "AttributeError" s!"'module' object has no attribute '{name}' and no __dict__ for setting new attributes" rt = .error (.exc ev) rt') ∨
  (∃ a c cd d i clsObj, o = .ref a ∧ PlainInst rt a c cd d i clsObj ∧
    v = .null ∧ (methodNames "object").contains name = false ∧
    dictPopStr (.ref d) name rt = .ok false rt ∧
    raiseS (α := Unit) "AttributeError" s!"'{clsObj.name}' object has no attribute '{name}'" rt = .error (.exc ev) rt')

theorem concreteOMExt2_setAttr_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (o : Val) (name : String) (v ev : Val)
    (h : ConcreteAttrWriteErr rt rt' o name v ev) :
    (concreteOMExt2 P ext).setAttr ctx o name v rt = .error (.exc ev) rt' := by
  show setAttrImpl (mkOM P 23) ctx o name v rt = .error (.exc ev) rt'
  generalize (mkOM P 23) = om
  rcases h with ⟨rfl, herr⟩ | ⟨a, mname, d, rfl, hmod, hno, herr⟩ |
                ⟨a, c, cd, d, i, clsObj, rfl, hp, rfl, hno, hpop, herr⟩
  · have hnone : builtinOwnAttr "NoneType" name = none := rfl
    by_cases ho : (methodNames "object").contains name = true
    · have hobj : builtinOwnAttr "object" name = some (.methDescr "object" name) := by
        simpa [builtinOwnAttr, List.contains_iff_mem] using ho
      have htl : typeLookup (.cls "NoneType") name rt = .ok (some (.methDescr "object" name)) rt := by
        simp [typeLookup, typeLookup.go, mroOf, builtinMro, isBuiltinExcName, excBase,
          hnone, hobj, bind, EStateM.bind, pure, EStateM.pure]
      simp [setAttrImpl, typeOf, immType, userLookup_cls, htl, tpName, typeNameOf,
        bind, EStateM.bind, pure, EStateM.pure]
      simpa [toStr_eq, String.append_assoc, toStr_append] using herr
    · have hobj : builtinOwnAttr "object" name = none := by
        simpa [builtinOwnAttr, List.contains_iff_mem] using ho
      have htl : typeLookup (.cls "NoneType") name rt = .ok none rt := by
        simp [typeLookup, typeLookup.go, mroOf, builtinMro, isBuiltinExcName, excBase,
          hnone, hobj, bind, EStateM.bind, pure, EStateM.pure]
      simp [setAttrImpl, typeOf, immType, userLookup_cls, htl, tpName, typeNameOf,
        bind, EStateM.bind, pure, EStateM.pure]
      simpa [toStr_eq, String.append_assoc, toStr_append] using herr
  · simp [setAttrImpl, typeOf, getObj, hmod, userLookup_module_none,
      typeLookup_module_none rt name hno, tpName, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
    simpa [toStr_eq, String.append_assoc, toStr_append] using herr
  · simp [setAttrImpl, typeOf, getObj, hp.hInst, hp.hClsRef,
      userLookup_plainInst rt a c cd d i clsObj "__delattr__" hp,
      typeLookup_plainInst_none rt a c cd d i clsObj name hp hno,
      hp.hClsObj, hp.hNoSlots, hp.hHasDict, instDict, hp.hDictRef, hpop,
      noAttr, tpName, typeNameOf, herr, bind, EStateM.bind, pure, EStateM.pure]

/-! ### 2. `loadGlobal` and `isTrue` (`.ok` and `.error`) -/

/-- Concrete `NameError` from `loadGlobal` when `name` is absent from exact `globals` and `builtins`. -/
def ConcreteGlobalMiss (rt rt' : Rt) (f : Frame) (name : String) (ev : Val) : Prop :=
  ∃ g gd b bd,
    f.globals = .ref g ∧ rt.heap[g]? = some (.dict gd) ∧
    dictGetStr (.ref g) name rt = .ok none rt ∧
    f.builtins = .ref b ∧ rt.heap[b]? = some (.dict bd) ∧
    dictGetStr (.ref b) name rt = .ok none rt ∧
    formatExcCheckArg (α := Val) "NameError" (nameErrorMsg name) name rt = .error (.exc ev) rt'

theorem concrete_loadGlobal_of_miss (rt rt' : Rt) (f : Frame) (name : String) (ev : Val)
    (h : ConcreteGlobalMiss rt rt' f name ev) :
    ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt →
      loadGlobal e name r = .error (.exc ev) { r with rt := rt' } := by
  intro e r hfg hfb hrt
  cases r with
  | mk fr rr =>
    dsimp at hfg hfb hrt; subst hrt
    rcases h with ⟨g, gd, b, bd, hgm, hgd, hmg, hbm, hbd, hmb, herr⟩
    simp [loadGlobal, getFrame, optItem, isExactDict, getObj, liftM, monadLift,
      MonadLift.monadLift, RM.lift, hfg, hfb, hgm, hgd, hmg, hbm, hbd, hmb, herr,
      bind, EStateM.bind, pure, EStateM.pure]

theorem concreteOMExt2_isTrue_of_truthy (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (v : Val) (b : Bool) (h : ConcreteTruthy rt v b) :
    (concreteOMExt2 P ext).isTrue ctx v rt = .ok b rt :=
  concreteOM_isTrue_of_truthy P ctx rt v b h

/-- Concrete `TypeError` from `isTrue` on `NotImplemented`. -/
def ConcreteTruthyErr (rt rt' : Rt) (v ev : Val) : Prop :=
  v = .notImpl ∧
    typeError (α := Bool) "NotImplemented should not be used in a boolean context" rt = .error (.exc ev) rt'

theorem concreteOMExt2_isTrue_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (v ev : Val) (h : ConcreteTruthyErr rt rt' v ev) :
    (concreteOMExt2 P ext).isTrue ctx v rt = .error (.exc ev) rt' := by
  rcases h with ⟨rfl, herr⟩
  show isTrueImpl (mkOM P 23) ctx .notImpl rt = .error (.exc ev) rt'
  generalize (mkOM P 23) = om
  simp [isTrueImpl, herr]

/-! ### 3. `binaryOp`, `evalCompareOp`, `negative`, `invert` (`.ok` and `.error`) -/

/-- Extended concrete binary-op predicate adding ALL `intBinary` ops (`//`, `%`, `/`, `<<`, `>>`, `**`, ...). -/
def ConcreteBinOp2 (rt : Rt) (nb : Nat) (l r res : Val) : Prop :=
  ConcreteBinOp rt nb l r res ∨
  (∃ a b : Int, l = .int a ∧ r = .int b ∧ nb ≠ 26 ∧
    intBinary (if nb ≥ 13 then nb - 13 else nb) a b rt = .ok (some res) rt)

theorem concreteOMExt2_binaryOp_of_op (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (nb : Nat) (l r res : Val) (h : ConcreteBinOp2 rt nb l r res) :
    (concreteOMExt2 P ext).binaryOp ctx nb l r rt = .ok res rt := by
  rcases h with h1 | ⟨a, b, rfl, rfl, hnb, hint⟩
  · exact concreteOM_binaryOp_of_op P ctx rt nb l r res h1
  · show binaryOpImpl (mkOM P 23) ctx nb (.int a) (.int b) rt = .ok res rt
    exact binary_int (mkOM P 23) ctx nb a b rt res hnb hint

private theorem binary_int_err (om : ObjModel) (ctx : Ctx) (nb : Nat) (a b : Int)
    (rt rt' : Rt) (ev : Val) (hnb : nb ≠ 26)
    (h : intBinary (if nb ≥ 13 then nb - 13 else nb) a b rt = .error (.exc ev) rt') :
    binaryOpImpl om ctx nb (.int a) (.int b) rt = .error (.exc ev) rt' := by
  have h26 : (nb == 26) = false := by simpa using hnb
  simp only [binaryOpImpl, h26]
  by_cases hi : nb ≥ 13
  · simp only [hi, ite_true] at h
    simp [hi, typeOf, immType, userLookup_cls, isSubtype, mroOf, payload, bind, EStateM.bind, pure,
      EStateM.pure, builtinBinary, intOf, h]
  · simp only [hi, ite_false] at h
    simp [hi, typeOf, immType, userLookup_cls, isSubtype, mroOf, payload, bind, EStateM.bind, pure,
      EStateM.pure, builtinBinary, intOf, h]

private theorem seqBinary_none_none (om : ObjModel) (ctx : Ctx) (nb : Nat) (rt : Rt) :
    seqBinary om ctx nb .none .none rt = .ok none rt := by
  match nb with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | _ + 7 => rfl

private theorem seqBinary_none_int (om : ObjModel) (ctx : Ctx) (nb : Nat) (a : Int) (rt : Rt) :
    seqBinary om ctx nb .none (.int a) rt = .ok none rt := by
  match nb with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | _ + 7 => rfl

private theorem seqBinary_int_none (om : ObjModel) (ctx : Ctx) (nb : Nat) (a : Int) (rt : Rt) :
    seqBinary om ctx nb (.int a) .none rt = .ok none rt := by
  match nb with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | _ + 7 => rfl

/-- Concrete error predicate for `binaryOp`: integer exceptions (`ZeroDivisionError`, etc.)
and `TypeError` on `None` operands (including `nb = 26` subscript). -/
def ConcreteBinOpErr (rt rt' : Rt) (nb : Nat) (l r ev : Val) : Prop :=
  (nb ≠ 26 ∧ ∃ a b : Int, l = .int a ∧ r = .int b ∧
    intBinary (if nb ≥ 13 then nb - 13 else nb) a b rt = .error (.exc ev) rt') ∨
  (nb ≠ 26 ∧ l = .none ∧ r = .none ∧
    typeError (α := Val) s!"unsupported operand type(s) for {opSymbol nb}: 'NoneType' and 'NoneType'" rt = .error (.exc ev) rt') ∨
  (nb ≠ 26 ∧ ∃ a : Int, l = .none ∧ r = .int a ∧
    typeError (α := Val) s!"unsupported operand type(s) for {opSymbol nb}: 'NoneType' and 'int'" rt = .error (.exc ev) rt') ∨
  (nb ≠ 26 ∧ ∃ a : Int, l = .int a ∧ r = .none ∧
    typeError (α := Val) s!"unsupported operand type(s) for {opSymbol nb}: 'int' and 'NoneType'" rt = .error (.exc ev) rt') ∨
  (nb = 26 ∧ l = .none ∧
    typeError (α := Val) "'NoneType' object is not subscriptable" rt = .error (.exc ev) rt')

private theorem isSubtype_none_none (rt : Rt) : isSubtype (.cls "NoneType") (.cls "NoneType") rt = .ok true rt := rfl
private theorem isSubtype_int_none (rt : Rt) : isSubtype (.cls "int") (.cls "NoneType") rt = .ok false rt := rfl
private theorem isSubtype_none_int (rt : Rt) : isSubtype (.cls "NoneType") (.cls "int") rt = .ok false rt := rfl
private theorem mulSeqFallback_nn (om : ObjModel) (ctx : Ctx) (inp : Bool) (rt : Rt) :
    mulSeqFallback om ctx inp .none .none rt = .ok none rt := by cases inp <;> rfl
private theorem mulSeqFallback_ni (om : ObjModel) (ctx : Ctx) (inp : Bool) (a : Int) (rt : Rt) :
    mulSeqFallback om ctx inp .none (.int a) rt = .ok none rt := by cases inp <;> rfl
private theorem mulSeqFallback_in (om : ObjModel) (ctx : Ctx) (inp : Bool) (a : Int) (rt : Rt) :
    mulSeqFallback om ctx inp (.int a) .none rt = .ok none rt := by cases inp <;> rfl
private theorem seqError_nn (nb : Nat) (rt : Rt) : seqError nb .none .none rt = .ok none rt := by
  cases nb <;> rfl
private theorem seqError_ni (nb : Nat) (a : Int) (rt : Rt) : seqError nb .none (.int a) rt = .ok none rt := by
  cases nb <;> rfl
private theorem seqError_in (nb : Nat) (a : Int) (rt : Rt) : seqError nb (.int a) .none rt = .ok none rt := by
  cases nb <;> rfl

private theorem builtinBinary_nn (om : ObjModel) (ctx : Ctx) (nb : Nat) (rt : Rt) :
    builtinBinary om ctx nb .none .none rt = .ok none rt := by
  simp only [builtinBinary, intOf, seqBinary_none_none, EStateM.bind, pure, EStateM.pure]
private theorem builtinBinary_ni (om : ObjModel) (ctx : Ctx) (nb : Nat) (a : Int) (rt : Rt) :
    builtinBinary om ctx nb .none (.int a) rt = .ok none rt := by
  simp only [builtinBinary, intOf, seqBinary_none_int, EStateM.bind, pure, EStateM.pure]
private theorem builtinBinary_in (om : ObjModel) (ctx : Ctx) (nb : Nat) (a : Int) (rt : Rt) :
    builtinBinary om ctx nb (.int a) .none rt = .ok none rt := by
  simp only [builtinBinary, intOf, seqBinary_int_none, EStateM.bind, pure, EStateM.pure]

private theorem binop_msg_eq (s a b : String) :
    toString "unsupported operand type(s) for " ++ toString s ++ toString ": '" ++ toString a ++
      toString "' and '" ++ toString b ++ toString "'" =
    toString "unsupported operand type(s) for " ++ toString s ++ toString (": '" ++ a ++ "' and '" ++ b ++ "'") := by
  simp only [toStr_eq, String.append_assoc]

theorem concreteOMExt2_binaryOp_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (nb : Nat) (l r ev : Val) (h : ConcreteBinOpErr rt rt' nb l r ev) :
    (concreteOMExt2 P ext).binaryOp ctx nb l r rt = .error (.exc ev) rt' := by
  show binaryOpImpl (mkOM P 23) ctx nb l r rt = .error (.exc ev) rt'
  generalize (mkOM P 23) = om
  rcases h with ⟨hnb, a, b, rfl, rfl, hint⟩ | ⟨hnb, rfl, rfl, herr⟩ |
                ⟨hnb, a, rfl, rfl, herr⟩ | ⟨hnb, a, rfl, rfl, herr⟩ | ⟨rfl, rfl, herr⟩
  · exact binary_int_err om ctx nb a b rt rt' ev hnb hint
  · have h26 : (nb == 26) = false := by simpa using hnb
    unfold binaryOpImpl; simp only [h26, Bool.false_eq_true, ite_false]
    by_cases hi : nb ≥ 13
    · simp only [hi, ite_true, ite_false, decide_true, typeOf, immType, userLookup_cls, isSubtype_none_none,
        payload, builtinBinary_nn, tpName, typeNameOf, Option.isSome_none, Bool.false_eq_true,
        Bool.and_false, Bool.false_and, Bool.or_true, Bool.not_false, bne_self_eq_false,
        bind, EStateM.bind, pure, EStateM.pure]
      by_cases h5 : nb - 13 = 5
      · simp only [show (nb - 13 == 5) = true from beq_iff_eq.mpr h5, ite_true, mulSeqFallback_nn, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "NoneType"]; exact herr
      · simp only [beq_false_of_ne h5, Bool.false_eq_true, ite_false, seqError_nn, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "NoneType"]; exact herr
    · simp only [hi, ite_true, ite_false, decide_false, typeOf, immType, userLookup_cls, isSubtype_none_none,
        payload, builtinBinary_nn, tpName, typeNameOf, Option.isSome_none, Bool.false_eq_true,
        Bool.and_false, Bool.false_and, Bool.or_true, Bool.not_false, bne_self_eq_false,
        bind, EStateM.bind, pure, EStateM.pure]
      by_cases h5 : nb = 5
      · simp only [show (nb == 5) = true from beq_iff_eq.mpr h5, ite_true, mulSeqFallback_nn, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "NoneType"]; exact herr
      · simp only [beq_false_of_ne h5, Bool.false_eq_true, ite_false, seqError_nn, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "NoneType"]; exact herr
  · have h26 : (nb == 26) = false := by simpa using hnb
    have hne_ni : (Val.cls "NoneType" != Val.cls "int") = true := rfl
    unfold binaryOpImpl; simp only [h26, Bool.false_eq_true, ite_false]
    by_cases hi : nb ≥ 13
    · simp only [hi, ite_true, ite_false, decide_true, typeOf, immType, userLookup_cls, isSubtype_int_none,
        hne_ni, Bool.true_and, payload, builtinBinary_ni, tpName, typeNameOf, Option.isSome_none,
        Bool.false_eq_true, Bool.and_false, Bool.false_and, Bool.or_true, Bool.not_false,
        bind, EStateM.bind, pure, EStateM.pure]
      by_cases h5 : nb - 13 = 5
      · simp only [show (nb - 13 == 5) = true from beq_iff_eq.mpr h5, ite_true, mulSeqFallback_ni, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "int"]; exact herr
      · simp only [beq_false_of_ne h5, Bool.false_eq_true, ite_false, seqError_ni, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "int"]; exact herr
    · simp only [hi, ite_true, ite_false, decide_false, typeOf, immType, userLookup_cls, isSubtype_int_none,
        hne_ni, Bool.true_and, payload, builtinBinary_ni, tpName, typeNameOf, Option.isSome_none,
        Bool.false_eq_true, Bool.and_false, Bool.false_and, Bool.or_true, Bool.not_false,
        bind, EStateM.bind, pure, EStateM.pure]
      by_cases h5 : nb = 5
      · simp only [show (nb == 5) = true from beq_iff_eq.mpr h5, ite_true, mulSeqFallback_ni, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "int"]; exact herr
      · simp only [beq_false_of_ne h5, Bool.false_eq_true, ite_false, seqError_ni, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "NoneType" "int"]; exact herr
  · have h26 : (nb == 26) = false := by simpa using hnb
    have hne_in : (Val.cls "int" != Val.cls "NoneType") = true := rfl
    unfold binaryOpImpl; simp only [h26, Bool.false_eq_true, ite_false]
    by_cases hi : nb ≥ 13
    · simp only [hi, ite_true, ite_false, decide_true, typeOf, immType, userLookup_cls, isSubtype_none_int,
        hne_in, Bool.true_and, payload, builtinBinary_in, tpName, typeNameOf, Option.isSome_none,
        Bool.false_eq_true, Bool.and_false, Bool.false_and, Bool.or_true, Bool.not_false,
        bind, EStateM.bind, pure, EStateM.pure]
      by_cases h5 : nb - 13 = 5
      · simp only [show (nb - 13 == 5) = true from beq_iff_eq.mpr h5, ite_true, mulSeqFallback_in, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "int" "NoneType"]; exact herr
      · simp only [beq_false_of_ne h5, Bool.false_eq_true, ite_false, seqError_in, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "int" "NoneType"]; exact herr
    · simp only [hi, ite_true, ite_false, decide_false, typeOf, immType, userLookup_cls, isSubtype_none_int,
        hne_in, Bool.true_and, payload, builtinBinary_in, tpName, typeNameOf, Option.isSome_none,
        Bool.false_eq_true, Bool.and_false, Bool.false_and, Bool.or_true, Bool.not_false,
        bind, EStateM.bind, pure, EStateM.pure]
      by_cases h5 : nb = 5
      · simp only [show (nb == 5) = true from beq_iff_eq.mpr h5, ite_true, mulSeqFallback_in, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "int" "NoneType"]; exact herr
      · simp only [beq_false_of_ne h5, Bool.false_eq_true, ite_false, seqError_in, EStateM.bind, EStateM.pure]
        rw [binop_msg_eq (opSymbol nb) "int" "NoneType"]; exact herr
  · simp [binaryOpImpl, getItemImpl, typeOf, immType, userLookup_cls, payload, isType,
      tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]
    simpa [toStr_eq, String.append_assoc, toStr_append] using herr

theorem concreteOMExt2_evalCompareOp_of_cmp (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (arg : Nat) (l r res : Val) (h : ConcreteCompare arg l r res) :
    evalCompareOp (concreteOMExt2 P ext) ctx arg l r rt = .ok res rt :=
  concreteOM_evalCompareOp_of_cmp P ctx rt arg l r res h

/-- Concrete `TypeError` from ordering comparisons (`<`, `<=`, `>`, `>=`) on incompatible types. -/
def ConcreteCompareErr (rt rt' : Rt) (arg : Nat) (l r ev : Val) : Prop :=
  let op := arg >>> 5
  (op = 0 ∨ op = 1 ∨ op = 4 ∨ op = 5) ∧
  ((l = .none ∧ (∃ b : Int, r = .int b) ∧
      typeError (α := Val) s!"'{opName op}' not supported between instances of 'NoneType' and 'int'" rt = .error (.exc ev) rt') ∨
   ((∃ a : String, l = .str a) ∧ (∃ b : Int, r = .int b) ∧
      typeError (α := Val) s!"'{opName op}' not supported between instances of 'str' and 'int'" rt = .error (.exc ev) rt'))

private theorem isSubtype_int_str (rt : Rt) : isSubtype (.cls "int") (.cls "str") rt = .ok false rt := rfl

theorem concreteOMExt2_evalCompareOp_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (arg : Nat) (l r ev : Val) (h : ConcreteCompareErr rt rt' arg l r ev) :
    evalCompareOp (concreteOMExt2 P ext) ctx arg l r rt = .error (.exc ev) rt' := by
  have hrc : (concreteOMExt2 P ext).richCompare ctx l r (arg >>> 5) rt = .error (.exc ev) rt' := by
    show richCompareImpl (mkOM P 23) ctx l r (arg >>> 5) rt = .error (.exc ev) rt'
    generalize (mkOM P 23) = om
    dsimp only [ConcreteCompareErr] at h
    rcases h with ⟨hop, ⟨rfl, ⟨b, rfl⟩, herr⟩ | ⟨⟨a, rfl⟩, ⟨b, rfl⟩, herr⟩⟩
    · rcases hop with h0 | h1 | h4 | h5 <;>
        (first
          | (simp [richCompareImpl, h0, typeOf, immType, userLookup_cls, isSubtype_int_none, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h0, opName, toStr_eq, String.append_assoc, toStr_append] using herr)
          | (simp [richCompareImpl, h1, typeOf, immType, userLookup_cls, isSubtype_int_none, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h1, opName, toStr_eq, String.append_assoc, toStr_append] using herr)
          | (simp [richCompareImpl, h4, typeOf, immType, userLookup_cls, isSubtype_int_none, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h4, opName, toStr_eq, String.append_assoc, toStr_append] using herr)
          | (simp [richCompareImpl, h5, typeOf, immType, userLookup_cls, isSubtype_int_none, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h5, opName, toStr_eq, String.append_assoc, toStr_append] using herr))
    · rcases hop with h0 | h1 | h4 | h5 <;>
        (first
          | (simp [richCompareImpl, h0, typeOf, immType, userLookup_cls, isSubtype_int_str, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h0, opName, toStr_eq, String.append_assoc, toStr_append] using herr)
          | (simp [richCompareImpl, h1, typeOf, immType, userLookup_cls, isSubtype_int_str, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h1, opName, toStr_eq, String.append_assoc, toStr_append] using herr)
          | (simp [richCompareImpl, h4, typeOf, immType, userLookup_cls, isSubtype_int_str, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h4, opName, toStr_eq, String.append_assoc, toStr_append] using herr)
          | (simp [richCompareImpl, h5, typeOf, immType, userLookup_cls, isSubtype_int_str, payload, builtinCompare, intOf, tpName, typeNameOf, bind, EStateM.bind, pure, EStateM.pure]; simpa [h5, opName, toStr_eq, String.append_assoc, toStr_append] using herr))
  unfold evalCompareOp; simp only [bind, EStateM.bind, pure]; rw [hrc]

theorem concreteOMExt2_negative_of_neg (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (v res : Val) (h : ConcreteNeg v res) :
    (concreteOMExt2 P ext).negative ctx v rt = .ok res rt :=
  concreteOM_negative_of_neg P ctx rt v res h

/-- Concrete `TypeError` from unary `-` on `None` or `str`. -/
def ConcreteNegErr (rt rt' : Rt) (v ev : Val) : Prop :=
  (v = .none ∧ typeError (α := Val) "bad operand type for unary -: 'NoneType'" rt = .error (.exc ev) rt') ∨
  (∃ s : String, v = .str s ∧ typeError (α := Val) "bad operand type for unary -: 'str'" rt = .error (.exc ev) rt')

theorem concreteOMExt2_negative_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (v ev : Val) (h : ConcreteNegErr rt rt' v ev) :
    (concreteOMExt2 P ext).negative ctx v rt = .error (.exc ev) rt' := by
  show negativeImpl (mkOM P 23) ctx v rt = .error (.exc ev) rt'
  generalize (mkOM P 23) = om
  rcases h with ⟨rfl, herr⟩ | ⟨s, rfl, herr⟩ <;>
    (simp [negativeImpl, callDunder, typeOf, immType, userLookup_cls, tpName, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
     simpa [toStr_eq, String.append_assoc, toStr_append] using herr)

theorem concreteOMExt2_invert_of_inv (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt : Rt) (v res : Val) (h : ConcreteInv v res) :
    (concreteOMExt2 P ext).invert ctx v rt = .ok res rt :=
  concreteOM_invert_of_inv P ctx rt v res h

/-- Concrete `TypeError` from unary `~` on `None` or `str`. -/
def ConcreteInvErr (rt rt' : Rt) (v ev : Val) : Prop :=
  (v = .none ∧ typeError (α := Val) "bad operand type for unary ~: 'NoneType'" rt = .error (.exc ev) rt') ∨
  (∃ s : String, v = .str s ∧ typeError (α := Val) "bad operand type for unary ~: 'str'" rt = .error (.exc ev) rt')

theorem concreteOMExt2_invert_of_err (P : Program) (ext : HostExt2) (ctx : Ctx)
    (rt rt' : Rt) (v ev : Val) (h : ConcreteInvErr rt rt' v ev) :
    (concreteOMExt2 P ext).invert ctx v rt = .error (.exc ev) rt' := by
  show invertImpl (mkOM P 23) ctx v rt = .error (.exc ev) rt'
  generalize (mkOM P 23) = om
  rcases h with ⟨rfl, herr⟩ | ⟨s, rfl, herr⟩ <;>
    (simp [invertImpl, callDunder, typeOf, immType, userLookup_cls, tpName, typeNameOf,
      bind, EStateM.bind, pure, EStateM.pure]
     simpa [toStr_eq, String.append_assoc, toStr_append] using herr)

end PyLean.Tier2.ConcreteBridgeExt2
