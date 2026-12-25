import PyLean.PyGrammar.Peg.InferAE
import PyLean.PyGrammar.Peg.First

set_option maxRecDepth 100000

/-!
Decidable grammar-wide sort and span checker for `pygrammar-peg-parser-output-validates`.
Verifies via `decide +kernel` that every reachable non-`guardInvalid` alternative in
`GrammarData.lean` (from `r0 = file`) is closed under reachability, respects `ruleSorts`,
preserves `LocSpanInv`, and satisfies `ExtraOk` / `DebugFmtItems` prerequisites.
-/

namespace PyLean.PyGrammar.Peg

open Lexer Check

/-- Reachability mask over the 458 rules of `GrammarData.lean` starting from `r0 = file`
(excluding `guardInvalid` alternatives, which are unreachable when `callInvalidRules = false`). -/
def reachMask : Array Bool := #[
  true, false, false, false, true, true, false, false, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, true,
  false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false,
  false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false,
  false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false,
  false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false,
  false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true,
  true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, true,
  false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false,
  false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false,
  false, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false,
  false, true, false, false, true, true, true, true, true, true, true, true, true, true, false, false,
  false, false, false, false, false, false, false, true, false, false
]

/-- Fixed-point sort table for all 458 rules of `GrammarData.lean`. -/
def ruleSorts : Array PegSort := #[
  .mod, .any, .any, .any, (.neSeq .stmt), (.neSeq .stmt), .any, .any,
  (.neSeq .stmt), .stmt, .stmt, .stmt, .exprLoad, .any, .stmt, .stmt,
  .stmt, .stmt, .stmt, .stmt, .stmt, .stmt, .stmt, .stmt,
  .stmt, .stmt, .stmt, (.neSeq .alias_), (.neSeq .alias_), .alias_, (.neSeq .alias_), .alias_,
  .nameLoad, (.neSeq .stmt), (.neSeq .exprLoad), .stmt, .classDef, .stmt, .funcDef, .args,
  .args, (.neSeq .arg), .slashWith, .starEtc, .arg, .arg, .arg, .ndPairReq,
  .ndPairOpt, .arg, .arg, .exprLoad, .exprLoad, .exprLoad, .stmt, .stmt,
  (.neSeq .stmt), .stmt, .stmt, .stmt, .withItem, .stmt, .handler, .handler,
  (.neSeq .stmt), .stmt, .exprLoad, .case_, .exprLoad, .patFalse, .patFalse, .patFalse,
  .patFalse, .patFalse, .patFalse, .mapKeyExpr, .matchValExpr, .signedNum, .signedReal, .realNum,
  .imagNum, .patFalse, .captureName, .patFalse, .patFalse, .attrExpr, .nameOrAttr, .patFalse,
  .patFalse, (.neSeq .patTrue), (.neSeq .patTrue), .patTrue, .patTrue, .patFalse, (.neSeq .kpPairMap), .kpPairMap,
  .captureName, .patFalse, (.neSeq .patFalse), (.neSeq .kpPairKw), .kpPairKw, .stmt, (.neSeq .typeParam), (.neSeq .typeParam),
  .typeParam, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad,
  .exprLoad, .exprLoad, (.neSeq .exprLoad), (.neSeq .exprLoad), .exprLoad, .exprLoad, .exprLoad, .exprLoad,
  .exprLoad, .exprLoad, .exprLoad, .exprLoad, .cmpopPair, .cmpopPair, .cmpopPair, .cmpopPair,
  .cmpopPair, .cmpopPair, .cmpopPair, .cmpopPair, .cmpopPair, .cmpopPair, .cmpopPair, .exprLoad,
  .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad,
  .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .args, .args,
  (.neSeq .arg), .slashWith, .starEtc, .arg, .arg, .ndPairReq, .ndPairOpt, .arg,
  .exprLoad, .exprLoad, .resTokMeta, .resTokMeta, .exprLoad, .matchValExpr, .exprLoad, .exprLoad,
  .resTokMeta, .exprLoad, .exprLoad, .matchValExpr, .matchValExpr, .matchValExpr, .exprLoad, .exprLoad,
  .exprLoad, .exprLoad, (.neSeq .kvPair), .kvPair, .kvPairNN, (.neSeq .comp), .comp, .exprLoad,
  .exprLoad, .exprLoad, .exprLoad, .callArgs, .callArgs, (.neSeq .kwOrStarred), .exprLoad, .kwOrStarred,
  .kwOrStarred, .exprStore, (.neSeq .exprStore), (.neSeq .exprStore), .exprStore, .exprStore, .exprStore, .exprStore,
  .exprStore, .exprLoad, .nwTok, (.neSeq .exprDel), .exprDel, .exprDel, .any, .nwTok,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .bot,
  .bot, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, (.neSeq (.neSeq .stmt)),
  (.seq .stmt), (.neSeq .stmt), .any, .nwTok, .nwTok, .nwTok, .nwTok, .exprLoad,
  .exprStore, (.neSeq .exprStore), (.seq .nameLoad), (.neSeq .nameLoad), .any, .exprLoad, (.seq .nwTok), (.neSeq .nwTok),
  (.seq .alias_), (.neSeq .alias_), .nameLoad, (.seq .alias_), (.neSeq .alias_), (.neSeq .exprLoad), (.opt .callArgs), .exprLoad,
  (.seq .arg), (.seq .ndPairReq), (.neSeq .arg), (.neSeq .ndPairReq), (.seq .ndPairOpt), (.neSeq .ndPairOpt), (.seq .withItem), (.neSeq .withItem),
  .nwTok, (.neSeq .handler), (.neSeq .handler), (.neSeq .case_), (.seq .patFalse), (.neSeq .patFalse), .nwTok, .nwTok,
  .nwTok, (.seq .patTrue), (.neSeq .patTrue), (.seq .kpPairMap), (.neSeq .kpPairMap), .mapKeyExpr, (.seq .patFalse), (.neSeq .patFalse),
  (.seq .kpPairKw), (.neSeq .kpPairKw), (.seq .typeParam), (.neSeq .typeParam), (.neSeq .exprLoad), (.neSeq .exprLoad), (.seq .exprLoad), (.neSeq .exprLoad),
  (.seq .exprLoad), (.neSeq .exprLoad), (.neSeq .exprLoad), (.neSeq .exprLoad), (.neSeq .cmpopPair), (.opt .nwTok), (.seq .exprLoad), (.neSeq .exprLoad),
  (.opt .exprLoad), .exprLoad, .exprLoad, .exprLoad, .exprLoad, (.seq .arg), (.seq .ndPairReq), (.neSeq .arg),
  (.neSeq .ndPairReq), (.seq .ndPairOpt), (.neSeq .ndPairOpt), (.seq .exprLoad), (.seq .exprLoad), (.seq .exprLoad), (.seq .exprLoad), (.neSeq .matchValExpr),
  (.neSeq .matchValExpr), (.neSeq .exprLoad), (.seq .kvPair), (.neSeq .kvPair), (.neSeq .comp), (.seq .exprLoad), .exprLoad, (.seq .exprLoad),
  (.neSeq .exprLoad), (.neSeq .kwOrStarred), (.seq .kwOrStarred), (.neSeq .kwOrStarred), (.seq .kwOrStarred), (.neSeq .kwOrStarred), (.seq .exprStore), (.seq .exprStore),
  (.neSeq .exprStore), (.neSeq .exprStore), .exprStore, (.seq .exprDel), (.neSeq .exprDel), .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .any,
  .any, .any, .any, .bot, .nwTok, .any, .any, .any,
  .any, .matchValExpr, .any, .any, .exprStore, .nwTok, .exprLoad, .exprLoad,
  .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprLoad, .exprStore, .any, .any,
  .any, .any, .any, .any, .any, .any, .any, .exprLoad,
  .any, .any
]

def isReachable (id : Nat) : Bool := reachMask.getD id false

def ruleSort (id : Nat) : PegSort := ruleSorts.getD id .any

def isLoopRule (id : Nat) : Bool :=
  match (ruleOf id).kind with
  | .loop0 | .loop1 => true
  | _ => false

def callReachable : Call → Bool
  | .rule id | .forcedRule id _ => isReachable id
  | _ => true

def itemsReachable : List Item → Bool
  | [] => true
  | .call c :: rest | .opt c :: rest | .look _ c :: rest => callReachable c && itemsReachable rest
  | .cut :: rest => itemsReachable rest

def callSort : Call → PegSort × Bool
  | .tok ty => (if isNonWs ty then .nwTok else .any, false)
  | .name => (.nameLoad, false)
  | .number => (.numConst, false)
  | .string => (.nwTok, false)
  | .softKeywordToken => (.nameLoad, false)
  | .softKw _ => (.nameLoad, false)
  | .forcedTok ty _ => (if isNonWs ty then .nwTok else .any, false)
  | .forcedRule id _ | .rule id => (ruleSort id, isLoopRule id)

def itemsEnvAux : List Item → List PegSort → List Bool → Bool → List PegSort × List Bool × Bool
  | [], ss, os, hb => (ss.reverse, os.reverse, hb)
  | .call c :: rest, ss, os, hb =>
    let (s, o) := callSort c
    itemsEnvAux rest (s :: ss) (o :: os) (hb || s == .bot)
  | .opt c :: rest, ss, os, hb =>
    let (s, o) := callSort c
    itemsEnvAux rest (mkOpt s :: ss) (o :: os) hb
  | .look _ _ :: rest, ss, os, hb => itemsEnvAux rest ss os hb
  | .cut :: rest, ss, os, hb => itemsEnvAux rest (.any :: ss) (false :: os) hb

def itemsEnv (items : List Item) : List PegSort × List Bool × Bool :=
  itemsEnvAux items [] [] false

def isR82Alt (a : Alt) : Bool :=
  !a.extra &&
  match a.items, a.action with
  | [.look false (.softKw [95]), .call .name, .look false (.rule 320)],
    some (.call .set_expr_context [.var 0, .ctor .Store]) => true
  | _, _ => false

def isDebugFmtAlt (r : Rule) (a : Alt) : Bool :=
  r.extra && a.extra &&
  match a.items with
  | [.call (.tok 25), .call (.rule 12), .opt (.tok 22), .opt (.rule 162), .opt (.rule _), .call (.tok 26)] => true
  | _ => false

def altExtraOk (r : Rule) (a : Alt) : Bool :=
  r.extra && a.extra &&
  !(itemsFirst firstOf a.items).1 &&
  (itemsFirst firstOf a.items).2.all isNonWs

def checkAlt (r : Rule) (target : PegSort) (isGather : Bool) (a : Alt) : Bool :=
  if a.guardInvalid then true
  else if !itemsReachable a.items then false
  else if isR82Alt a then subSort .captureName target
  else
    let (sorts, ords, hasBot) := itemsEnv a.items
    if hasBot then true
    else
      let exOk := altExtraOk r a
      let dbg := isDebugFmtAlt r a
      match a.action with
      | some act => subSort (inferAE sorts ords exOk dbg act) target && aeSpanSafe sorts ords exOk dbg act
      | none =>
        if a.nvars > 1 then
          if isGather then
            subSort (.neSeq (joinTwo (sorts.getD 0 (.opt .bot)) (elemOfSeq (sorts.getD 1 (.opt .bot))))) target
          else subSort .any target
        else subSort (sorts.getD 0 (.opt .bot)) target

def checkRule (id : Nat) : Bool :=
  if !isReachable id then true
  else
    let r := ruleOf id
    match r.kind with
    | .normal => r.alts.all (checkAlt r (ruleSort id) false)
    | .gather => r.alts.all (checkAlt r (ruleSort id) true)
    | .loop0 =>
      match ruleSort id with
      | .seq e =>
        !r.extra &&
        match r.alts with
        | a :: _ => !a.guardInvalid && !a.extra && checkAlt r e false a
        | [] => false
      | _ => false
    | .loop1 =>
      match ruleSort id with
      | .neSeq e =>
        !r.extra &&
        match r.alts with
        | a :: _ => !a.guardInvalid && !a.extra && checkAlt r e false a
        | [] => false
      | _ => false

def checkGrammar : Bool :=
  isReachable 0 && (ruleSort 0 == .mod) && (List.range ruleCount).all checkRule

theorem grammarChecks_ok : checkGrammar = true := by
  unfold checkGrammar
  decide +kernel

theorem isReachable_lt {id : Nat} (h : isReachable id = true) : id < ruleCount := by
  unfold isReachable at h
  by_cases hlt : id < reachMask.size
  · exact hlt
  · simp [Array.getD, hlt] at h

theorem isReachable_zero : isReachable 0 = true := by
  have h := grammarChecks_ok
  unfold checkGrammar at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

theorem ruleSort_zero : ruleSort 0 = .mod := by
  have h := grammarChecks_ok
  unfold checkGrammar at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

theorem checkRule_ok {id : Nat} (hr : isReachable id = true) : checkRule id = true := by
  have h := grammarChecks_ok
  unfold checkGrammar at h
  simp only [Bool.and_eq_true] at h
  exact List.all_eq_true.mp h.2 id (List.mem_range.mpr (isReachable_lt hr))

end PyLean.PyGrammar.Peg
