import PyLean.Tier2.ConcreteBridgeExt2Host
import PyLean.Tier2.ConcreteBridgeExt2Core
import PyLean.Tier2.ConcreteBridgeExt2Lemmas

/-!
PyLean.Tier2.ConcreteBridgeExt2Witness — Concrete non-vacuity witness lemmas proving
every core heap/object predicate and every `HostExt2` predicate (`.ok` and `.error`)
in `ConcreteBridgeExt2` is satisfiable on explicit concrete states.
-/

namespace PyLean.Tier2.ConcreteBridgeExt2

open PyLean.Bytecode
open PyLean.Bytecode.Proto
open PyLean.Bytecode.Uop
open PyLean.Tier2.ConcreteBridge
open PyLean.Tier2.ConcreteBridgeExt

/-- Explicit concrete runtime heap with a plain instance (`3`), class (`2`), class dict (`1`),
instance dict (`0`, containing `"x" ↦ 42`), module (`4`), empty dict (`5`),
1-element list (`6`), empty list (`7`), empty tuple (`8`), and range (`9`). -/
def witnessRt : Rt :=
  { heap := #[
      .dict { entries := #[{ hash := hashStr "x", key := .str "x", value := .int 42 }], version := 1 },
      .dict { entries := #[], version := 1 },
      .cls { name := "C", qualname := "C", bases := [.cls "object"],
             mro := [.ref 2, .cls "object"], dict := 1 },
      .inst { cls := .ref 2, dict := .ref 0 },
      .module "m" 0,
      .dict { entries := #[], version := 1 },
      .list #[.int 10],
      .list #[],
      .tuple #[],
      .range 0 10 2 5
    ] }

def witnessFrame : Frame := { globals := .ref 5, builtins := .ref 5 }

private theorem witness_plainInst :
    PlainInst witnessRt 3 2 1 0
      { cls := .ref 2, dict := .ref 0 }
      { name := "C", qualname := "C", bases := [.cls "object"],
        mro := [.ref 2, .cls "object"], dict := 1 } :=
  { hInst := rfl, hClsRef := rfl, hDictRef := rfl, hNoExc := rfl
    hClsObj := rfl, hMro := rfl, hClsDict := rfl
    hClsDictEmpty := ⟨1, rfl⟩, hNoSlots := rfl, hHasDict := rfl, hBaseNull := rfl }

private theorem witness_dictGet_x :
    dictGetStr (.ref 0) "x" witnessRt = .ok (some (.int 42)) witnessRt := by
  simp [dictGetStr, getDict, getObj, witnessRt, dictFind, dictFind.go, strKeyEq,
    bind, EStateM.bind, pure, EStateM.pure]

private theorem witness_dictGet_miss :
    dictGetStr (.ref 0) "missing" witnessRt = .ok none witnessRt := by
  by_cases hh : hashStr "x" = hashStr "missing" <;>
    simp [dictGetStr, getDict, getObj, witnessRt, dictFind, dictFind.go, strKeyEq, hh,
      bind, EStateM.bind, pure, EStateM.pure]

private theorem witness_dictGet_empty :
    dictGetStr (.ref 5) "missing" witnessRt = .ok none witnessRt :=
  dictGetStr_empty_dict witnessRt 5 1 "missing" rfl

private theorem witness_dictPop_miss :
    dictPopStr (.ref 0) "missing" witnessRt = .ok false witnessRt := by
  by_cases hh : hashStr "x" = hashStr "missing" <;>
    simp [dictPopStr, getDict, getObj, witnessRt, dictFind, dictFind.go, strKeyEq, hh,
      bind, EStateM.bind, pure, EStateM.pure]

private theorem raiseS_is_exc {α : Type} (cls msg : String) :
    ∃ ev rt', raiseS (α := α) cls msg ({} : Rt) = .error (.exc ev) rt' := by
  simp only [raiseS, newExc, mkTuple, alloc, raiseVal, setObject, topmostExc,
    bind, EStateM.bind, pure, EStateM.pure, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
  exact ⟨_, _, rfl⟩

private theorem raiseS_is_exc_w {α : Type} (cls msg : String) :
    ∃ ev rt', raiseS (α := α) cls msg witnessRt = .error (.exc ev) rt' := by
  simp only [raiseS, newExc, mkTuple, alloc, raiseVal, setObject, topmostExc, witnessRt,
    bind, EStateM.bind, pure, EStateM.pure, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
  exact ⟨_, _, rfl⟩

/-! ### Core `.ok` Non-Vacuity Witnesses -/

theorem witness_attrRead2 : ∃ rt o n v, ConcreteAttrRead2 rt o n v :=
  ⟨witnessRt, .ref 3, "x", .int 42,
    Or.inl (Or.inl ⟨3, 2, 1, 0, _, _, rfl, witness_plainInst, by decide, by decide, by decide, witness_dictGet_x⟩)⟩

theorem witness_attrRead2_class : ∃ rt o n v, ConcreteAttrRead2 rt o n v :=
  ⟨witnessRt, .ref 3, "__class__", .ref 2,
    Or.inr (Or.inl ⟨3, 2, 1, 0, _, _, rfl, witness_plainInst, rfl, rfl⟩)⟩

theorem witness_methodRead : ∃ rt o n fn, ConcreteMethodRead rt o n fn :=
  ⟨witnessRt, .ref 3, "x", .int 42,
    Or.inl ⟨3, 2, 1, 0, _, _, rfl, witness_plainInst, by decide, by decide, witness_dictGet_x⟩⟩

theorem witness_attrWrite : ∃ rt rt' o n v, ConcreteAttrWrite rt rt' o n v := by
  have hset : ∃ rt', dictSetStr (.ref 0) "y" (.int 1) witnessRt = .ok () rt' := by
    by_cases hh : hashStr "x" = hashStr "y" <;>
      (simp [dictSetStr, getDict, getObj, witnessRt, dictFind, dictFind.go, strKeyEq,
        dictInsertAt, freshVersion, putDict, setObj, hh, bind, EStateM.bind, pure, EStateM.pure]
       try exact ⟨_, rfl⟩)
  rcases hset with ⟨rt', hset⟩
  exact ⟨witnessRt, rt', .ref 3, "y", .int 1,
    ⟨3, 2, 1, 0, _, _, rfl, witness_plainInst, by decide, by decide, hset⟩⟩

theorem witness_truthy : ∃ rt v b, ConcreteTruthy rt v b :=
  ⟨witnessRt, .bool true, true, Or.inl rfl⟩

theorem witness_binOp2 : ∃ rt nb l r res, ConcreteBinOp2 rt nb l r res :=
  ⟨witnessRt, 2, .int 7, .int 2, .int (Int.fdiv 7 2),
    Or.inr ⟨7, 2, rfl, rfl, by decide, by simp [intBinary, pure, EStateM.pure]⟩⟩

theorem witness_contains : ∃ rt c item b, ConcreteContains rt c item b :=
  ⟨witnessRt, .str "abc", .str "", true, Or.inl ⟨"abc", "", rfl, rfl, by simp⟩⟩

theorem witness_getItem : ∃ rt c k res, ConcreteGetItem rt c k res :=
  ⟨witnessRt, .ref 6, .int 0, .int 10, Or.inl ⟨6, #[.int 10], 0, rfl, rfl, rfl, rfl, by decide⟩⟩

theorem witness_setItem : ∃ rt rt' c k v, ConcreteSetItem rt rt' c k v :=
  ⟨witnessRt, _, .ref 6, .int 0, .int 99,
    ⟨6, #[.int 10], 0, rfl, rfl, rfl, by decide, by decide, by decide, by decide, rfl⟩⟩

theorem witness_delItem : ∃ rt rt' c k, ConcreteDelItem rt rt' c k :=
  ⟨witnessRt, _, .ref 6, .int 0,
    ⟨6, #[.int 10], 0, rfl, rfl, rfl, by decide, by decide, by decide, by decide, rfl⟩⟩

/-! ### Core `.error` Non-Vacuity Witnesses -/

theorem witness_attrErr : ∃ rt rt' o n ev, ConcreteAttrErr rt rt' o n ev := by
  rcases raiseS_is_exc_w (α := Val) "AttributeError" "'C' object has no attribute 'missing'" with ⟨ev, rt', herr⟩
  exact ⟨witnessRt, rt', .ref 3, "missing", ev,
    Or.inl ⟨3, 2, 1, 0, _, _, rfl, witness_plainInst, by decide, by decide, by decide, witness_dictGet_miss, herr⟩⟩

theorem witness_methodErr : ∃ rt rt' o n ev, ConcreteMethodErr rt rt' o n ev := by
  rcases raiseS_is_exc_w (α := Val) "AttributeError" "'C' object has no attribute 'missing'" with ⟨ev, rt', herr⟩
  exact ⟨witnessRt, rt', .ref 3, "missing", ev,
    Or.inl ⟨3, 2, 1, 0, _, _, rfl, witness_plainInst, by decide, by decide, by decide, witness_dictGet_miss, herr⟩⟩

theorem witness_attrWriteErr : ∃ rt rt' o n v ev, ConcreteAttrWriteErr rt rt' o n v ev := by
  rcases raiseS_is_exc (α := Unit) "AttributeError"
      "'NoneType' object has no attribute 'x' and no __dict__ for setting new attributes" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, "x", .int 1, ev, Or.inl ⟨rfl, herr⟩⟩

theorem witness_globalMiss : ∃ rt rt' fr n ev, ConcreteGlobalMiss rt rt' fr n ev := by
  have hfmt : ∃ ev rt', formatExcCheckArg (α := Val) "NameError" (nameErrorMsg "missing") "missing" witnessRt = .error (.exc ev) rt' := by
    simp [formatExcCheckArg, newExc, mkTuple, alloc, excData, setExcData, getObj, setObj,
      raiseVal, setObject, topmostExc, topmostExc.go, witnessRt,
      bind, EStateM.bind, pure, EStateM.pure, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
  rcases hfmt with ⟨ev, rt', hfmt⟩
  exact ⟨witnessRt, rt', witnessFrame, "missing", ev, 5, { entries := #[], version := 1 }, 5, { entries := #[], version := 1 },
    rfl, rfl, witness_dictGet_empty, rfl, rfl, witness_dictGet_empty, hfmt⟩

theorem witness_truthyErr : ∃ rt rt' v ev, ConcreteTruthyErr rt rt' v ev := by
  rcases raiseS_is_exc (α := Bool) "TypeError"
      "NotImplemented should not be used in a boolean context" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .notImpl, ev, ⟨rfl, herr⟩⟩

theorem witness_binOpErr : ∃ rt rt' nb l r ev, ConcreteBinOpErr rt rt' nb l r ev := by
  rcases raiseS_is_exc (α := Option Val) "ZeroDivisionError" "division by zero" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', 2, .int 1, .int 0, ev,
    Or.inl ⟨by decide, 1, 0, rfl, rfl, by simpa [intBinary] using herr⟩⟩

theorem witness_compareErr : ∃ rt rt' arg l r ev, ConcreteCompareErr rt rt' arg l r ev := by
  rcases raiseS_is_exc (α := Val) "TypeError"
      "'<' not supported between instances of 'NoneType' and 'int'" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', 0, .none, .int 1, ev, ⟨Or.inl rfl, Or.inl ⟨rfl, ⟨1, rfl⟩, herr⟩⟩⟩

theorem witness_containsErr : ∃ rt rt' c item ev, ConcreteContainsErr rt rt' c item ev := by
  rcases raiseS_is_exc (α := Bool) "TypeError"
      "argument of type 'NoneType' is not a container or iterable" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, .int 1, ev, Or.inr (Or.inr ⟨rfl, herr⟩)⟩

theorem witness_getItemErr : ∃ rt rt' c k ev, ConcreteGetItemErr rt rt' c k ev := by
  rcases raiseS_is_exc (α := Val) "TypeError"
      "'NoneType' object is not subscriptable" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, .int 0, ev, ⟨rfl, herr⟩⟩

theorem witness_setItemErr : ∃ rt rt' c k v ev, ConcreteSetItemErr rt rt' c k v ev := by
  rcases raiseS_is_exc (α := Unit) "TypeError"
      "'NoneType' object does not support item assignment" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, .int 0, .int 1, ev, Or.inl ⟨rfl, herr⟩⟩

theorem witness_delItemErr : ∃ rt rt' c k ev, ConcreteDelItemErr rt rt' c k ev := by
  rcases raiseS_is_exc (α := Unit) "TypeError"
      "'NoneType' object doesn't support item deletion" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, .int 0, ev, Or.inl ⟨rfl, herr⟩⟩

theorem witness_negErr : ∃ rt rt' v ev, ConcreteNegErr rt rt' v ev := by
  rcases raiseS_is_exc (α := Val) "TypeError"
      "bad operand type for unary -: 'NoneType'" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, ev, Or.inl ⟨rfl, herr⟩⟩

theorem witness_invErr : ∃ rt rt' v ev, ConcreteInvErr rt rt' v ev := by
  rcases raiseS_is_exc (α := Val) "TypeError"
      "bad operand type for unary ~: 'NoneType'" with ⟨ev, rt', herr⟩
  exact ⟨{}, rt', .none, ev, Or.inl ⟨rfl, herr⟩⟩

/-! ### `HostExt2` `.ok` / `.error` Non-Vacuity Witness -/

def witnessExt2Ok : HostExt2 :=
  { call := fun _ _ _ rt => some (.ok .none rt)
    callDict := fun _ _ _ rt => some (.ok .none rt)
    importName := fun _ _ _ _ rt => some (.ok .none rt)
    importFrom := fun _ _ rt => some (.ok .none rt)
    isLazyImport := fun _ rt => some (.ok false rt)
    format := fun _ _ rt => some (.ok (.str "") rt)
    repr := fun _ rt => some (.ok (.str "") rt)
    str := fun _ rt => some (.ok (.str "") rt)
    lookupSpecial := fun _ _ rt => some (.ok none rt)
    dictMerge := fun _ _ rt => some (.ok none rt)
    dictUpdate := fun _ _ rt => some (.ok () rt)
    listExtend := fun _ _ rt => some (.ok () rt)
    intrinsic1 := fun _ _ _ rt => some (.ok .none rt)
    delAttr := fun _ _ rt => some (.ok () rt) }

def witnessExt2Err : HostExt2 :=
  { call := fun _ _ _ rt => some (.error (.exc .none) rt)
    callDict := fun _ _ _ rt => some (.error (.exc .none) rt)
    importName := fun _ _ _ _ rt => some (.error (.exc .none) rt)
    importFrom := fun _ _ rt => some (.error (.exc .none) rt)
    isLazyImport := fun _ rt => some (.error (.exc .none) rt)
    format := fun _ _ rt => some (.error (.exc .none) rt)
    repr := fun _ rt => some (.error (.exc .none) rt)
    str := fun _ rt => some (.error (.exc .none) rt)
    lookupSpecial := fun _ _ rt => some (.error (.exc .none) rt)
    dictMerge := fun _ _ rt => some (.error (.exc .none) rt)
    dictUpdate := fun _ _ rt => some (.error (.exc .none) rt)
    listExtend := fun _ _ rt => some (.error (.exc .none) rt)
    intrinsic1 := fun _ _ _ rt => some (.error (.exc .none) rt)
    delAttr := fun _ _ rt => some (.error (.exc .none) rt) }

theorem witness_hostExt2_ok :
    ConcreteExtCall2 witnessExt2Ok (.builtin "f") [] [] {} {} .none ∧
    ConcreteExtCallDict witnessExt2Ok .none .none .none {} {} .none ∧
    ConcreteExtImportName witnessExt2Ok {} "m" .none (.int 0) {} {} .none ∧
    ConcreteExtImportFrom witnessExt2Ok .none "x" {} {} .none ∧
    ConcreteExtIsLazyImport witnessExt2Ok .none {} {} false ∧
    ConcreteExtFormat witnessExt2Ok .none .null {} {} (.str "") ∧
    ConcreteExtRepr witnessExt2Ok .none {} {} (.str "") ∧
    ConcreteExtStr witnessExt2Ok .none {} {} (.str "") ∧
    ConcreteExtLookupSpecial witnessExt2Ok .none "x" {} {} none ∧
    ConcreteExtDictMerge witnessExt2Ok .none .none {} {} none ∧
    ConcreteExtDictUpdate witnessExt2Ok .none .none {} {} ∧
    ConcreteExtListExtend witnessExt2Ok .none .none {} {} ∧
    ConcreteExtIntrinsic1 witnessExt2Ok {} 0 .none {} {} .none ∧
    ConcreteExtDelAttr witnessExt2Ok .none "x" {} {} :=
  ⟨⟨"f", rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem witness_hostExt2_err :
    ConcreteExtCall2Err witnessExt2Err (.builtin "f") [] [] {} {} .none ∧
    ConcreteExtCallDictErr witnessExt2Err .none .none .none {} {} .none ∧
    ConcreteExtImportNameErr witnessExt2Err {} "m" .none (.int 0) {} {} .none ∧
    ConcreteExtImportFromErr witnessExt2Err .none "x" {} {} .none ∧
    ConcreteExtIsLazyImportErr witnessExt2Err .none {} {} .none ∧
    ConcreteExtFormatErr witnessExt2Err .none .null {} {} .none ∧
    ConcreteExtReprErr witnessExt2Err .none {} {} .none ∧
    ConcreteExtStrErr witnessExt2Err .none {} {} .none ∧
    ConcreteExtLookupSpecialErr witnessExt2Err .none "x" {} {} .none ∧
    ConcreteExtDictMergeErr witnessExt2Err .none .none {} {} .none ∧
    ConcreteExtDictUpdateErr witnessExt2Err .none .none {} {} .none ∧
    ConcreteExtListExtendErr witnessExt2Err .none .none {} {} .none ∧
    ConcreteExtIntrinsic1Err witnessExt2Err {} 0 .none {} {} .none ∧
    ConcreteExtDelAttrErr witnessExt2Err .none "x" {} {} .none :=
  ⟨⟨"f", rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end PyLean.Tier2.ConcreteBridgeExt2
