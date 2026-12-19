import Lean
import PyLean.Bytecode.WP

/-!
Certified Lean 4 metaprogramming tactics (`bytecode_wp_step` and `bytecode_wp`) for
discharging `PyLean.Bytecode.evalFrame` and `PyLean.Bytecode.runLoop` equality goals
in `O(1)` per instruction step without unfolding `execOp` or building nested record updates.
-/

namespace PyLean.Bytecode.WP

open Lean Meta Elab Tactic
open PyLean.Bytecode
open PyLean.Bytecode.Uop

private def valTy : Expr := Lean.mkConst ``Val
private def rtTy : Expr := Lean.mkConst ``Rt
private def errTy : Expr := Lean.mkConst ``Err
private def regsTy : Expr := Lean.mkConst ``Regs
private def frameTy : Expr := Lean.mkConst ``Frame
private def codeTy : Expr := Lean.mkConst ``Code
private def natTy : Expr := Lean.mkConst ``Nat
private def boolTy : Expr := Lean.mkConst ``Bool
private def strTy : Expr := Lean.mkConst ``String
private def listValTy : Expr := Lean.mkApp (Lean.mkConst ``List [Level.zero]) valTy
private def listFrameTy : Expr := Lean.mkApp (Lean.mkConst ``List [Level.zero]) frameTy

private def mkEOk (σ α val s : Expr) : Expr :=
  mkAppN (Lean.mkConst ``EStateM.Result.ok [Level.zero]) #[errTy, σ, α, val, s]

private def mkEErr (σ α err s : Expr) : Expr :=
  mkAppN (Lean.mkConst ``EStateM.Result.error [Level.zero]) #[errTy, σ, α, err, s]

private def mkExcErr (ev : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``Err.exc) ev

private def mkListNil (ty : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``List.nil [Level.zero]) ty

private def mkListCons (ty h t : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``List.cons [Level.zero]) ty h t

private def mkConsList (ty : Expr) (xs : List Expr) (tail? : Option Expr := none) : Expr :=
  xs.foldr (mkListCons ty) (tail?.getD (mkListNil ty))

private def mkValArray (xs : List Expr) : Expr :=
  mkApp2 (Lean.mkConst ``List.toArray [Level.zero]) valTy (mkConsList valTy xs)

private def mkOptionSome (ty x : Expr) : Expr :=
  mkApp2 (Lean.mkConst ``Option.some [Level.zero]) ty x

private def mkOptionNone (ty : Expr) : Expr :=
  mkApp (Lean.mkConst ``Option.none [Level.zero]) ty

private def mkInstr (opName : Name) (argLit : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``Instr.mk) (Lean.mkConst opName) argLit (mkListNil valTy)

private def mkGetElem? (_arrTy _elemTy _idxTy arr idx : Expr) : MetaM Expr :=
  mkAppM ``GetElem?.getElem? #[arr, idx]

/-- Shallow projection-function mapping for `St`, `Regs`, and `Frame` so we never unfold
`tracebackHere`, `setExcInfoVal`, `Rt` fields, or `Code` blobs prematurely. -/
private def structProjFn? : Name → Option (Name × Nat)
  | ``St.regs => some (``St, 0)
  | ``St.stack => some (``St, 1)
  | ``Regs.rt => some (``Regs, 0)
  | ``Regs.frame => some (``Regs, 1)
  | ``Regs.prev => some (``Regs, 2)
  | ``Regs.next => some (``Regs, 3)
  | ``Frame.code => some (``Frame, 0)
  | ``Frame.funcobj => some (``Frame, 1)
  | ``Frame.globals => some (``Frame, 2)
  | ``Frame.builtins => some (``Frame, 3)
  | ``Frame.locals => some (``Frame, 4)
  | ``Frame.instrPtr => some (``Frame, 5)
  | ``Frame.returnOffset => some (``Frame, 6)
  | ``Frame.fast => some (``Frame, 7)
  | ``Frame.stack => some (``Frame, 8)
  | ``Frame.owner => some (``Frame, 9)
  | _ => none

private partial def reduceStruct (e : Expr) : MetaM Expr := do
  let e ← whnfCore e
  match e with
  | .proj sName idx inner =>
    let inner' ← reduceStruct inner
    if let some r ← reduceProj? (.proj sName idx inner') then
      reduceStruct r
    else
      return .proj sName idx inner'
  | _ =>
    if let some fn := e.getAppFn.constName? then
      if e.getAppNumArgs == 1 then
        if let some (sName, idx) := structProjFn? fn then
          let inner' ← reduceStruct e.appArg!
          if let some r ← reduceProj? (.proj sName idx inner') then
            return (← reduceStruct r)
          else
            return .proj sName idx inner'
    return e

private partial def evalBool? (e : Expr) : MetaM (Option Bool) := do
  let e ← reduceStruct e
  if e.isAppOfArity ``Bool.true 0 then
    return some true
  if e.isAppOfArity ``Bool.false 0 then
    return some false
  if e.isAppOfArity ``Bool.not 1 then
    return (← evalBool? e.appArg!).map (!·)
  if !e.hasFVar && !e.hasMVar then
    let w ← whnf e
    if w.isAppOfArity ``Bool.true 0 then return some true
    if w.isAppOfArity ``Bool.false 0 then return some false
  return none

mutual
private partial def splitConsListAux (e : Expr) : MetaM (List Expr × Expr) := do
  let e ← reduceStruct e
  if e.isAppOfArity ``List.cons 3 then
    let args := e.getAppArgs
    let (tl, rest) ← splitConsListAux args[2]!
    return (args[1]! :: tl, rest)
  else if e.isAppOfArity ``List.append 3 then
    let args := e.getAppArgs
    let (lhs, ltail) ← splitConsListAux args[1]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← splitConsListAux args[2]!
      return (lhs ++ rhs, rtail)
    else
      return ([], e)
  else if e.isAppOfArity ``HAppend.hAppend 6 then
    let args := e.getAppArgs
    let (lhs, ltail) ← splitConsListAux args[4]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← splitConsListAux args[5]!
      return (lhs ++ rhs, rtail)
    else
      return ([], e)
  else
    return ([], e)

private partial def evalNat? (e : Expr) : MetaM (Option Nat) := do
  let e ← reduceStruct e
  if let some n := e.rawNatLit? then
    return some n
  if e.isAppOfArity ``List.length 2 then
    let (items, tail) ← splitConsListAux e.appArg!
    if tail.isAppOfArity ``List.nil 1 then
      return some items.length
  if e.isAppOfArity ``condJumpNext 4 then
    let args := e.getAppArgs
    if !args[0]!.hasFVar && !args[0]!.hasMVar then
      if let (some pcVal, some argVal, some jVal) :=
          (← evalNat? args[1]!, ← evalNat? args[2]!, ← evalBool? args[3]!) then
        let closed := mkApp4 (Lean.mkConst ``condJumpNext) args[0]! (mkNatLit pcVal) (mkNatLit argVal)
          (Lean.mkConst (if jVal then ``Bool.true else ``Bool.false))
        let w ← whnf closed
        if let some n := w.rawNatLit? then
          return some n
  if e.isAppOfArity ``HAdd.hAdd 6 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat? args[4]!, ← evalNat? args[5]!) then
      return some (a + b)
  if e.isAppOfArity ``Nat.add 2 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat? args[0]!, ← evalNat? args[1]!) then
      return some (a + b)
  if e.isAppOfArity ``HSub.hSub 6 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat? args[4]!, ← evalNat? args[5]!) then
      return some (a - b)
  if e.isAppOfArity ``Nat.sub 2 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat? args[0]!, ← evalNat? args[1]!) then
      return some (a - b)
  if e.isAppOfArity ``HMul.hMul 6 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat? args[4]!, ← evalNat? args[5]!) then
      return some (a * b)
  if e.isAppOfArity ``Nat.mul 2 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat? args[0]!, ← evalNat? args[1]!) then
      return some (a * b)
  if !e.hasFVar && !e.hasMVar then
    let w ← whnf e
    if let some n := w.rawNatLit? then
      return some n
  (Meta.evalNat e).run
end

private def splitConsList (e : Expr) : MetaM (List Expr × Expr) :=
  splitConsListAux e

private def evalValIsNone? (e : Expr) : MetaM (Option Bool) := do
  let e ← reduceStruct e
  match e.getAppFn.constName? with
  | some ``Val.none => return some true
  | some ``Val.null | some ``Val.bool | some ``Val.int | some ``Val.tagged
  | some ``Val.float | some ``Val.str | some ``Val.bytes | some ``Val.ref
  | some ``Val.cls | some ``Val.builtin | some ``Val.methDescr => return some false
  | _ => return none

private partial def evalStackList (e : Expr) : MetaM (List Expr × Expr) := do
  let e ← reduceStruct e
  if e.isAppOfArity ``List.cons 3 then
    let args := e.getAppArgs
    let (tl, rest) ← evalStackList args[2]!
    return (args[1]! :: tl, rest)
  else if e.isAppOfArity ``List.nil 1 then
    return ([], e)
  else if e.isAppOfArity ``List.append 3 then
    let args := e.getAppArgs
    let (lhs, ltail) ← evalStackList args[1]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← evalStackList args[2]!
      return (lhs ++ rhs, rtail)
    else
      return ([], e)
  else if e.isAppOfArity ``HAppend.hAppend 6 then
    let args := e.getAppArgs
    let (lhs, ltail) ← evalStackList args[4]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← evalStackList args[5]!
      return (lhs ++ rhs, rtail)
    else
      return ([], e)
  else if e.isAppOfArity ``List.reverse 2 then
    let args := e.getAppArgs
    let (items, tail) ← evalStackList args[1]!
    if tail.isAppOfArity ``List.nil 1 then
      return (items.reverse, mkListNil valTy)
    else
      return ([], e)
  else if e.isAppOfArity ``List.drop 3 then
    let args := e.getAppArgs
    let some k ← evalNat? args[1]! | return ([], e)
    let (items, tail) ← evalStackList args[2]!
    if k == 0 then
      return (items, tail)
    else if k ≤ items.length then
      return (items.drop k, tail)
    else if tail.isAppOfArity ``List.nil 1 then
      return ([], mkListNil valTy)
    else
      return ([], e)
  else if e.isAppOfArity ``ite 5 then
    let args := e.getAppArgs
    let prop := args[1]!
    let inst := args[2]!
    if !prop.hasFVar && !prop.hasMVar && !inst.hasFVar && !inst.hasMVar then
      let dec ← whnf (mkApp2 (Lean.mkConst ``decide) prop inst)
      if dec.isAppOfArity ``Bool.true 0 then
        return (← evalStackList args[3]!)
      if dec.isAppOfArity ``Bool.false 0 then
        return (← evalStackList args[4]!)
    return ([], e)
  else
    return ([], e)

private def cleanStackExpr (e : Expr) : MetaM Expr := do
  let (items, tail) ← evalStackList e
  let items' ← items.mapM fun x => do
    let xw ← reduceStruct x
    if xw.isAppOfArity ``Val.tagged 1 then
      if let some k ← evalNat? xw.appArg! then
        return Lean.mkApp (Lean.mkConst ``Val.tagged) (mkNatLit k)
    return x
  let clean := mkConsList valTy items' (some tail)
  if ← isDefEq e clean then return clean else return e

private partial def parseValArray? (e : Expr) : MetaM (Option (List Expr)) := do
  let e ← reduceStruct e
  if e.isAppOfArity ``List.toArray 2 || e.isAppOfArity ``Array.mk 2 then
    let (items, tail) ← splitConsList e.appArg!
    if tail.isAppOfArity ``List.nil 1 then return some items
    return none
  if e.isAppOfArity ``Array.setIfInBounds 4 then
    let args := e.getAppArgs
    let some items ← parseValArray? args[1]! | return none
    let some idx ← evalNat? args[2]! | return none
    if idx < items.length then
      return some (items.set idx args[3]!)
    else
      return some items
  if e.isAppOfArity ``Array.replicate 3 then
    let args := e.getAppArgs
    let some n ← evalNat? args[1]! | return none
    if n ≤ 64 then
      return some (List.replicate n args[2]!)
    return none
  return none

private def cleanFrame (fr : Expr) : MetaM Expr := do
  let fr ← reduceStruct fr
  if fr.isFVar then return fr
  let mut fields : Array Expr := #[]
  for i in [:10] do
    let fi ← reduceStruct (.proj ``Frame i fr)
    let fi' ←
      if i == 5 then
        match ← evalNat? fi with
        | some pc => pure (mkNatLit pc)
        | none => pure fi
      else if i == 7 then
        match ← parseValArray? fi with
        | some xs =>
          let arr' := mkValArray xs
          if ← isDefEq fi arr' then pure arr' else pure fi
        | none => pure fi
      else
        pure fi
    fields := fields.push fi'
  if let .proj ``Frame 0 base := fields[0]! then
    let allFromBase := (List.range 10).all fun i =>
      match fields[i]! with
      | .proj ``Frame j b => i == j && b == base
      | _ => false
    if allFromBase then return base
  let frClean := mkAppN (Lean.mkConst ``Frame.mk) fields
  if ← isDefEq frClean fr then return frClean else return fr

private def cleanRegs (regs : Expr) : MetaM Expr := do
  let regs ← reduceStruct regs
  let rt ← reduceStruct (.proj ``Regs 0 regs)
  let fr ← cleanFrame (.proj ``Regs 1 regs)
  let prev ← reduceStruct (.proj ``Regs 2 regs)
  let nextRaw ← reduceStruct (.proj ``Regs 3 regs)
  let next ← match ← evalNat? nextRaw with
    | some k => pure (mkNatLit k)
    | none => pure nextRaw
  let regsClean := mkAppN (Lean.mkConst ``Regs.mk) #[rt, fr, prev, next]
  if ← isDefEq regsClean regs then return regsClean else return regs

private def cleanSt (s : Expr) : MetaM Expr := do
  let s ← reduceStruct s
  let regs ← cleanRegs (.proj ``St 0 s)
  let stk ← cleanStackExpr (.proj ``St 1 s)
  let sClean := mkApp2 (Lean.mkConst ``St.mk) regs stk
  if ← isDefEq sClean s then return sClean else return s

/-- Split `k` (`1` or `2`) off `fuel` while keeping symbolic bases intact (`a + (m - k)`). -/
private partial def splitFuel (fuel : Expr) (k : Nat) : MetaM (Option Expr) := do
  if k == 0 then return some fuel
  if fuel.isAppOfArity ``HAdd.hAdd 6 then
    let args := fuel.getAppArgs
    let a := args[4]!
    let b := args[5]!
    if let some m ← evalNat? b then
      if m == k then
        if ← isDefEq fuel (← mkAppM ``HAdd.hAdd #[a, mkNatLit k]) then
          return some a
      else if m > k then
        let n' ← mkAppM ``HAdd.hAdd #[a, mkNatLit (m - k)]
        if ← isDefEq fuel (← mkAppM ``HAdd.hAdd #[n', mkNatLit k]) then
          return some n'
      else if m > 0 then
        if let some a' ← splitFuel a (k - m) then
          if ← isDefEq fuel (← mkAppM ``HAdd.hAdd #[a', mkNatLit k]) then
            return some a'
  if fuel.isAppOfArity ``Nat.add 2 then
    let args := fuel.getAppArgs
    let a := args[0]!
    let b := args[1]!
    if let some m ← evalNat? b then
      if m == k then
        if ← isDefEq fuel (← mkAppM ``HAdd.hAdd #[a, mkNatLit k]) then
          return some a
      else if m > k then
        let n' ← mkAppM ``HAdd.hAdd #[a, mkNatLit (m - k)]
        if ← isDefEq fuel (← mkAppM ``HAdd.hAdd #[n', mkNatLit k]) then
          return some n'
  if let some m ← evalNat? fuel then
    if m ≥ k then
      let n' := mkNatLit (m - k)
      if ← isDefEq fuel (← mkAppM ``HAdd.hAdd #[n', mkNatLit k]) then
        return some n'
  return none

/-- Search the local context for a hypothesis matching `target` (possibly quantified over `∀` or equality premises). -/
private def findHyp (target : Expr) : MetaM (Option Expr) := do
  let lctx ← getLCtx
  -- Exact match first so universally quantified hypotheses (e.g. `∀ sv, v ≠ .str sv`) match cleanly.
  for ldecl in lctx do
    if ldecl.isImplementationDetail then continue
    let st ← saveState
    try
      if ← isDefEq ldecl.type target then
        return some ldecl.toExpr
      restoreState st
    catch _ =>
      restoreState st
  for ldecl in lctx do
    if ldecl.isImplementationDetail then continue
    let st ← saveState
    try
      let (mvs, _, body) ← forallMetaTelescopeReducing ldecl.type
      if ← isDefEq body target then
        let mut allOk := true
        for mv in mvs do
          let mvInst ← instantiateMVars mv
          if mvInst.isMVar then
            let mTy ← inferType mvInst
            if let some (_, lhs, rhs) := mTy.eq? then
              if ← isDefEq lhs rhs then
                mv.mvarId!.assign (← mkEqRefl lhs)
              else
                allOk := false
                break
            else
              allOk := false
              break
        if allOk then
          let prf ← instantiateMVars (mkAppN ldecl.toExpr mvs)
          return some prf
      restoreState st
    catch _ =>
      restoreState st
  return none

private def findLocalCode (P codeIdx : Expr) : MetaM (Option (Expr × Expr)) := do
  let c ← mkFreshExprMVar codeTy
  let getE ← mkGetElem? (Lean.mkConst ``Program) codeTy natTy P codeIdx
  let tgt ← mkEq getE (mkOptionSome codeTy c)
  if let some hc ← findHyp tgt then
    let cVal ← instantiateMVars c
    return some (cVal, hc)
  return none

private partial def proveLtArraySize (idx : Nat) (arr : Expr) : MetaM (Option Expr) := do
  let arr ← reduceStruct arr
  let szE ← mkAppM ``Array.size #[arr]
  let tgt ← mkAppM ``LT.lt #[mkNatLit idx, szE]
  if let some h ← findHyp tgt then
    return some h
  if arr.isAppOfArity ``Array.setIfInBounds 4 then
    let args := arr.getAppArgs
    let inner := args[1]!
    if let some hIn ← proveLtArraySize idx inner then
      let eqSz ← mkAppOptM ``Array.size_setIfInBounds #[some valTy, some inner, some args[2]!, some args[3]!]
      let h ← mkEqMPR (← mkAppM ``congrArg #[← withLocalDeclD `n natTy fun n => do mkLambdaFVars #[n] (← mkAppM ``LT.lt #[mkNatLit idx, n]), eqSz]) hIn
      return some h
  return none

private partial def findFastElem (fast : Expr) (idx : Nat) : MetaM (Option (Expr × Expr)) := do
  let fast ← reduceStruct fast
  if let some xs ← parseValArray? fast then
    if h : idx < xs.length then
      let v := xs[idx]
      let lhs ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) valTy) valTy natTy fast (mkNatLit idx)
      if ← isDefEq lhs (mkOptionSome valTy v) then
        return some (v, ← mkEqRefl (mkOptionSome valTy v))
  if fast.isAppOfArity ``Array.setIfInBounds 4 then
    let args := fast.getAppArgs
    let inner := args[1]!
    let iExpr := args[2]!
    let aVal := args[3]!
    if let some iNat ← evalNat? iExpr then
      if iNat == idx then
        if let some hsz ← proveLtArraySize idx inner then
          let hself ← mkAppOptM ``Array.getElem?_setIfInBounds_self #[some valTy, some inner, some iExpr, some aVal]
          let hselfTy ← inferType hself
          let some (_, _, hselfRhs) := hselfTy.eq? | return none
          let iteArgs := hselfRhs.getAppArgs
          if hIte : hselfRhs.isAppOfArity ``ite 5 then
            let cProp := iteArgs[1]!
            let decInst := iteArgs[2]!
            let hlt ← mkExpectedTypeHint hsz cProp
            let hpos ← mkAppOptM ``ite_eq_left #[some cProp, some decInst, some hlt, some iteArgs[0]!, some iteArgs[3]!, some iteArgs[4]!]
            let h1 ← mkEqTrans hself hpos
            let tgt ← mkEq (← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) valTy) valTy natTy fast (mkNatLit idx)) (mkOptionSome valTy aVal)
            let h2 ← mkExpectedTypeHint h1 tgt
            return some (aVal, h2)
      else
        if let some (v, hIn) ← findFastElem inner idx then
          let hne ← mkFreshExprMVar (mkApp (Lean.mkConst ``Not) (← mkEq iExpr (mkNatLit idx)))
          let _ ← (hne.mvarId!.assign (← mkDecideProof (mkApp (Lean.mkConst ``Not) (← mkEq iExpr (mkNatLit idx)))))
          let hstep ← mkAppOptM ``Array.getElem?_setIfInBounds_ne #[some valTy, some inner, some iExpr, some (mkNatLit idx), some hne, some aVal]
          return some (v, ← mkEqTrans hstep hIn)
  let v ← mkFreshExprMVar valTy
  let lhs ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) valTy) valTy natTy fast (mkNatLit idx)
  let tgt ← mkEq lhs (mkOptionSome valTy v)
  if let some hv ← findHyp tgt then
    return some (← instantiateMVars v, hv)
  return none

private def resolveZeroLtRec (rt : Expr) : TacticM (Option Expr) := do
  let recExpr ← reduceStruct (mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt)
  let zeroInt ← mkAppOptM ``OfNat.ofNat #[some (Lean.mkConst ``Int), some (.lit (.natVal 0)), none]
  let tgtLt ← mkAppM ``LT.lt #[zeroInt, recExpr]
  if let some h ← findHyp tgtLt then
    return some h
  let m ← mkFreshExprMVar tgtLt
  let goals ← Tactic.run m.mvarId! (do
    evalTactic (← `(tactic| omega)))
  if goals.isEmpty then
    return some (← instantiateMVars m)
  return none

private def decodeInstr (c : Expr) (pc : Nat) : MetaM (Option (Name × Nat)) := do
  let instrsE ← whnf (mkApp (Lean.mkConst ``Code.instrs) c)
  let elemE ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) (Lean.mkConst ``Instr))
    (Lean.mkConst ``Instr) natTy instrsE (mkNatLit pc)
  let elemW ← whnf elemE
  if elemW.isAppOfArity ``Option.some 2 then
    let ins ← whnf elemW.appArg!
    if ins.isAppOfArity ``Instr.mk 3 then
      let args := ins.getAppArgs
      let opW ← whnf args[0]!
      let argW ← whnf args[1]!
      if let some opName := opW.constName? then
        if let some argVal ← evalNat? argW then
          return some (opName, argVal)
  return none

private def evalConstAt (c : Expr) (idx : Nat) : MetaM (Option (Expr × Expr)) := do
  let constsE ← whnf (mkApp (Lean.mkConst ``Code.consts) c)
  let getE ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) valTy) valTy natTy constsE (mkNatLit idx)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    let k := getW.appArg!
    let rflPrf ← mkEqRefl (mkOptionSome valTy k)
    if ← isDefEq getE (mkOptionSome valTy k) then
      return some (k, rflPrf)
  return none

private def evalNameAt (c : Expr) (idx : Nat) : MetaM (Option (String × Expr × Expr)) := do
  let namesE ← whnf (mkApp (Lean.mkConst ``Code.names) c)
  let getE ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) strTy) strTy natTy namesE (mkNatLit idx)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    let nmE ← whnf getW.appArg!
    if let .lit (.strVal s) := nmE then
      let sLit := mkStrLit s
      if ← isDefEq getE (mkOptionSome strTy sLit) then
        return some (s, sLit, ← mkEqRefl (mkOptionSome strTy sLit))
  return none

private def evalCommonConst (arg : Nat) : MetaM (Option (Expr × Expr)) := do
  let ccE := mkApp (Lean.mkConst ``commonConstVal) (mkNatLit arg)
  let ccW ← whnf ccE
  if ccW.isAppOfArity ``Option.some 2 then
    let v := ccW.appArg!
    if ← isDefEq ccE (mkOptionSome valTy v) then
      return some (v, ← mkEqRefl (mkOptionSome valTy v))
  return none

private def evalExcHandler (c : Expr) (lookupIdx : Nat) : MetaM (Option (Expr × Expr × Expr × Expr)) := do
  let tblE ← whnf (mkApp (Lean.mkConst ``Code.exceptiontable) c)
  let gehE := mkApp2 (Lean.mkConst ``getExceptionHandler) tblE (mkNatLit lookupIdx)
  let gehW ← whnf gehE
  let tripleTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) natTy
    (mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) natTy boolTy)
  if gehW.isAppOfArity ``Option.some 2 then
    let p1 ← whnf gehW.appArg!
    if p1.isAppOfArity ``Prod.mk 4 then
      let hNum := p1.getArg! 2
      let p2 ← whnf (p1.getArg! 3)
      if p2.isAppOfArity ``Prod.mk 4 then
        let lNum := p2.getArg! 2
        let lastiB := p2.getArg! 3
        let hN := match ← evalNat? hNum with | some n => mkNatLit n | none => hNum
        let lN := match ← evalNat? lNum with | some n => mkNatLit n | none => lNum
        let bE := match ← evalBool? lastiB with
          | some true => Lean.mkConst ``Bool.true
          | some false => Lean.mkConst ``Bool.false
          | none => lastiB
        let tup := mkApp4 (Lean.mkConst ``Prod.mk [Level.zero, Level.zero]) natTy
          (mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) natTy boolTy) hN
          (mkApp4 (Lean.mkConst ``Prod.mk [Level.zero, Level.zero]) natTy boolTy lN bE)
        let som := mkOptionSome tripleTy tup
        if ← isDefEq gehE som then
          return some (hN, lN, bE, ← mkEqRefl som)
  return none

private def evalExcHandlerNone? (c : Expr) (lookupIdx : Nat) : MetaM (Option Expr) := do
  let tblE ← whnf (mkApp (Lean.mkConst ``Code.exceptiontable) c)
  let gehE := mkApp2 (Lean.mkConst ``getExceptionHandler) tblE (mkNatLit lookupIdx)
  let gehW ← whnf gehE
  let tripleTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) natTy
    (mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) natTy boolTy)
  if gehW.isAppOfArity ``Option.none 1 then
    let non := mkOptionNone tripleTy
    if ← isDefEq gehE non then
      return some (← mkEqRefl non)
  return none

private def proveEmptyExcTable? (c : Expr) : MetaM (Option Expr) := do
  let tblE ← whnf (mkApp (Lean.mkConst ``Code.exceptiontable) c)
  let emptyArr := mkValArray [] -- type mismatch if we use valTy; need Nat
  let _ := emptyArr
  let nilNat := mkListNil natTy
  let emptyNatArr := mkApp2 (Lean.mkConst ``List.toArray [Level.zero]) natTy nilNat
  if ← isDefEq tblE emptyNatArr then
    return some (← mkEqRefl emptyNatArr)
  return none

private def resolveOwnerThread (fr : Expr) : MetaM (Option Expr) := do
  let ownE ← reduceStruct (.proj ``Frame 9 fr)
  let thr := Lean.mkConst ``FrameOwner.thread
  if ← isDefEq ownE thr then
    return some (← mkEqRefl thr)
  findHyp (← mkEq (mkApp (Lean.mkConst ``Frame.owner) fr) thr)

private def isPrevEntryFrame (prev : Expr) : MetaM (Option Expr) := do
  let prev ← reduceStruct prev
  let target := mkListCons frameTy (Lean.mkConst ``entryFrame) (mkListNil frameTy)
  if ← isDefEq prev target then
    return some (← mkEqRefl target)
  return none

private def proveValNeNull (self : Expr) : MetaM (Option Expr) := do
  let self ← reduceStruct self
  match self.getAppFn.constName? with
  | some ``Val.none | some ``Val.bool | some ``Val.int | some ``Val.tagged
  | some ``Val.float | some ``Val.str | some ``Val.bytes | some ``Val.ref
  | some ``Val.cls | some ``Val.builtin | some ``Val.methDescr =>
    let eqTy ← mkEq self (Lean.mkConst ``Val.null)
    let negTy := Lean.mkApp (Lean.mkConst ``Not) eqTy
    let prf ← withLocalDeclD `h eqTy fun h => do
      let body := mkApp4 (Lean.mkConst ``Val.noConfusion [Level.zero]) (Lean.mkConst ``False) self (Lean.mkConst ``Val.null) h
      mkLambdaFVars #[h] body
    if ← isDefEq (← inferType prf) negTy then
      return some prf
    return none
  | _ => return none

private def resolveNotFn (callable rt : Expr) : MetaM (Option Expr) := do
  let target ← mkEq (mkApp2 (Lean.mkConst ``PyLean.Bytecode.isFunction) callable rt)
    (mkEOk rtTy boolTy (Lean.mkConst ``Bool.false) rt)
  if let some h ← findHyp target then return some h
  let callable ← reduceStruct callable
  match callable.getAppFn.constName? with
  | some ``Val.null | some ``Val.none | some ``Val.bool | some ``Val.int
  | some ``Val.tagged | some ``Val.float | some ``Val.str | some ``Val.bytes
  | some ``Val.cls | some ``Val.builtin | some ``Val.methDescr =>
    let lhs := mkApp2 (Lean.mkConst ``PyLean.Bytecode.isFunction) callable rt
    let rhs := mkEOk rtTy boolTy (Lean.mkConst ``Bool.false) rt
    if ← isDefEq lhs rhs then
      return some (← mkEqRefl rhs)
    return none
  | _ => return none

private def resolvePendingNull (rt : Expr) : MetaM (Option Expr) := do
  let pend ← reduceStruct (mkApp (Lean.mkConst ``Rt.pendingExc) rt)
  let tgt ← mkEq pend (Lean.mkConst ``Val.null)
  if let some h ← findHyp tgt then return some h
  let tgtRaw ← mkEq (mkApp (Lean.mkConst ``Rt.pendingExc) rt) (Lean.mkConst ``Val.null)
  findHyp tgtRaw

/-- Apply `hstep : lhs = newTerm` to goal `LHS = rhs`, normalizing any `runLoop` state on `newTerm`. -/
private def applyStepEq (g : MVarId) (rhs hstep : Expr) : TacticM (Option MVarId) := do
  let eqTy ← inferType hstep
  let some (_, _, newLhs) := eqTy.eq? | return none
  if ← isDefEq newLhs rhs then
    let prf ← mkEqTrans hstep (← mkEqRefl rhs)
    g.assign prf
    return none
  let mut flatLhs := newLhs
  if newLhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
    let args := newLhs.getAppArgs
    let sClean ← cleanSt args[3]!
    let cand := mkApp4 (Lean.mkConst ``PyLean.Bytecode.runLoop) args[0]! args[1]! args[2]! sClean
    if ← isDefEq newLhs cand then
      flatLhs := cand
  let newGoal ← mkFreshExprMVar (← mkEq flatLhs rhs)
  let transPrf ← mkEqTrans hstep newGoal
  g.assign transPrf
  let gNext := newGoal.mvarId!
  if flatLhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
    -- If stack still contains non-normalized expressions like `withSelf`, try fast `dsimp only`.
    let args := flatLhs.getAppArgs
    let stk := (← reduceStruct args[3]!).getArg! 1
    let needsDsimp := stk.find? (fun e => e.isAppOf ``withSelf) |>.isSome
    if needsDsimp then
      let rem ← Tactic.run gNext (do
        evalTactic (← `(tactic| dsimp only [withSelf, List.length, List.drop, List.reverse, List.append, List.nil_append, List.cons_append])))
      if let g1 :: _ := rem then return some g1
      return none
  return some gNext

/-- Advance `evalFrame P om fuel f none rt = ...` one entry step. -/
private def stepEvalFrame (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let args := lhs.getAppArgs
  let P := args[0]!
  let om := args[1]!
  let fuel := args[2]!
  let f := args[3]!
  let exc := args[4]!
  let rt := args[5]!
  if !(← isDefEq exc (mkOptionNone valTy)) then
    return false
  let some hrec ← resolveZeroLtRec rt | return false
  let hEnter := mkAppN (Lean.mkConst ``evalFrame_enter) #[P, om, fuel, f, rt, hrec]
  let ptrM ← mkFreshExprMVar natTy
  let (pVal, hptr) ← match ← findHyp (← mkEq (mkApp (Lean.mkConst ``Frame.instrPtr) f) ptrM) with
    | some hptr0 =>
      let pRaw ← instantiateMVars ptrM
      pure (pRaw, hptr0)
    | none =>
      let pRaw ← reduceStruct (mkApp (Lean.mkConst ``Frame.instrPtr) f)
      let pClean ← match ← evalNat? pRaw with
        | some k => pure (mkNatLit k)
        | none => pure pRaw
      let fPtrE := mkApp (Lean.mkConst ``Frame.instrPtr) f
      if ← isDefEq fPtrE pClean then
        pure (pClean, ← mkEqRefl pClean)
      else
        return false
  let stkM ← mkFreshExprMVar listValTy
  let (stkVal, hstk) ← match ← findHyp (← mkEq (mkApp (Lean.mkConst ``Frame.stack) f) stkM) with
    | some hstk0 =>
      pure (← instantiateMVars stkM, hstk0)
    | none =>
      let stkRaw ← reduceStruct (mkApp (Lean.mkConst ``Frame.stack) f)
      let stkClean ← cleanStackExpr stkRaw
      let fStkE := mkApp (Lean.mkConst ``Frame.stack) f
      if ← isDefEq fStkE stkClean then
        pure (stkClean, ← mkEqRefl stkClean)
      else
        return false
  let arrM ← mkFreshExprMVar (mkApp (Lean.mkConst ``Array [Level.zero]) valTy)
  let hEnt ← match ← findHyp (← mkEq (mkApp (Lean.mkConst ``Frame.fast) f) arrM) with
    | some hfast =>
      let arr ← instantiateMVars arrM
      pure (mkAppN (Lean.mkConst ``enterState_with_fast_of) #[f, rt, arr, pVal, stkVal, hfast, hptr, hstk])
    | none =>
      pure (mkAppN (Lean.mkConst ``enterState_eq_of) #[f, rt, pVal, stkVal, hptr, hstk])
  let runCong ← mkCongrArg (mkApp3 (Lean.mkConst ``PyLean.Bytecode.runLoop) P om fuel) hEnt
  let fullPrf ← mkEqTrans hEnter runCong
  match ← applyStepEq g rhs fullPrf with
  | none => replaceMainGoal []; return true
  | some g' => replaceMainGoal [g']; return true

/-- Advance one `runLoop P om fuel s = rhs` instruction step. Returns `false` cleanly if
blocked at a symbolic branch or unmodeled opcode. -/
private def stepRunLoop (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let args := lhs.getAppArgs
  let P := args[0]!
  let om := args[1]!
  let fuel := args[2]!
  let s := ← cleanSt args[3]!
  if !(← isDefEq args[3]! s) then
    return false
  let regs ← reduceStruct (.proj ``St 0 s)
  let stk ← reduceStruct (.proj ``St 1 s)
  let rt ← reduceStruct (.proj ``Regs 0 regs)
  let fr ← reduceStruct (.proj ``Regs 1 regs)
  let prev ← reduceStruct (.proj ``Regs 2 regs)
  let nextE ← reduceStruct (.proj ``Regs 3 regs)
  let codeIdx ← reduceStruct (.proj ``Frame 0 fr)
  let fast ← reduceStruct (.proj ``Frame 7 fr)
  let some pc ← evalNat? nextE | return false
  let some (c, hc) ← findLocalCode P codeIdx | return false
  let some (opName, opArg) ← decodeInstr c pc | return false
  let pcLit := mkNatLit pc
  let argLit := mkNatLit opArg
  let (stkItems, stkTail) ← evalStackList stk
  let flatStack := mkConsList valTy stkItems (some stkTail)

  let commit (hstep : Expr) : TacticM Bool := do
    match ← applyStepEq g rhs hstep with
    | none => replaceMainGoal []; return true
    | some g' => replaceMainGoal [g']; return true

  match opName with
  | ``Op.RESUME =>
    let some n' ← splitFuel fuel 1 | return false
    let expectedIns := mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit)
    let getIns ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) (Lean.mkConst ``Instr)) (Lean.mkConst ``Instr) natTy (mkApp (Lean.mkConst ``Code.instrs) c) pcLit
    if !(← isDefEq getIns expectedIns) then return false
    let hi ← mkEqRefl expectedIns
    let some hp ← resolvePendingNull rt | return false
    commit (mkAppN (Lean.mkConst ``runLoop_RESUME) #[P, om, n', s, c, argLit, hc, hi, hp])

  | ``Op.NOT_TAKEN =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_NOT_TAKEN) #[P, om, n', s, c, argLit, hc, hi])

  | ``Op.NOP =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_NOP) #[P, om, n', s, c, argLit, hc, hi])

  | ``Op.PUSH_NULL =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_PUSH_NULL) #[P, om, n', s, c, argLit, hc, hi])

  | ``Op.LOAD_SMALL_INT =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_SMALL_INT) #[P, om, n', s, c, argLit, hc, hi])

  | ``Op.LOAD_CONST =>
    let some n' ← splitFuel fuel 1 | return false
    let some (k, hk) ← evalConstAt c opArg | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_CONST) #[P, om, n', s, c, argLit, k, hc, hi, hk])

  | ``Op.LOAD_COMMON_CONSTANT =>
    let some n' ← splitFuel fuel 1 | return false
    let some (v, hv) ← evalCommonConst opArg | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_COMMON_CONSTANT) #[P, om, n', s, c, argLit, v, hc, hi, hv])

  | ``Op.LOAD_FAST =>
    let some n' ← splitFuel fuel 1 | return false
    let some (v, hv) ← findFastElem fast opArg | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST) #[P, om, n', s, c, argLit, v, hc, hi, hv])

  | ``Op.LOAD_FAST_BORROW =>
    let some n' ← splitFuel fuel 1 | return false
    let some (v, hv) ← findFastElem fast opArg | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_BORROW) #[P, om, n', s, c, argLit, v, hc, hi, hv])

  | ``Op.LOAD_FAST_LOAD_FAST =>
    let some n' ← splitFuel fuel 1 | return false
    let some (a, ha) ← findFastElem fast (opArg >>> 4) | return false
    let some (b, hb) ← findFastElem fast (opArg &&& 15) | return false
    let hins ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_LOAD_FAST) #[P, om, n', s, c, argLit, a, b, hc, hins, ha, hb])

  | ``Op.LOAD_FAST_BORROW_LOAD_FAST_BORROW =>
    let some n' ← splitFuel fuel 1 | return false
    let some (a, ha) ← findFastElem fast (opArg >>> 4) | return false
    let some (b, hb) ← findFastElem fast (opArg &&& 15) | return false
    let hins ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW) #[P, om, n', s, c, argLit, a, b, hc, hins, ha, hb])

  | ``Op.STORE_FAST =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    if !(← isDefEq flatStack (mkListCons valTy v rest)) then return false
    let hst ← mkEqRefl (mkListCons valTy v rest)
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_STORE_FAST) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst])

  | ``Op.STORE_FAST_STORE_FAST =>
    let some n' ← splitFuel fuel 1 | return false
    let x :: y :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy x (mkListCons valTy y rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_STORE_FAST_STORE_FAST) #[P, om, n', s, c, argLit, x, y, rest, hc, hi, hst])

  | ``Op.POP_TOP =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_POP_TOP) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst])

  | ``Op.COPY =>
    let some n' ← splitFuel fuel 1 | return false
    if opArg == 0 || stkItems.length < opArg then return false
    let topItems := stkItems.take (opArg - 1)
    let b := stkItems[opArg - 1]!
    let restItems := stkItems.drop opArg
    let topE := mkConsList valTy topItems
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk ← mkAppM ``List.append #[topE, mkListCons valTy b rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_COPY) #[P, om, n', s, c, argLit, topE, b, rest, hc, hi, hst, hlen])

  | ``Op.SWAP =>
    let some n' ← splitFuel fuel 1 | return false
    if opArg < 2 || stkItems.length < opArg then return false
    let t := stkItems[0]!
    let midItems := (stkItems.drop 1).take (opArg - 2)
    let b := stkItems[opArg - 1]!
    let restItems := stkItems.drop opArg
    let midE := mkConsList valTy midItems
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy t (← mkAppM ``List.append #[midE, mkListCons valTy b rest])
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_SWAP) #[P, om, n', s, c, argLit, t, b, midE, rest, hc, hi, hst, hlen])

  | ``Op.IS_OP =>
    let some n' ← splitFuel fuel 1 | return false
    let r :: l :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy r (mkListCons valTy l rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_IS_OP) #[P, om, n', s, c, argLit, l, r, rest, hc, hi, hst])

  | ``Op.UNARY_NOT =>
    let some n' ← splitFuel fuel 1 | return false
    let top :: restItems := stkItems | return false
    let topW ← reduceStruct top
    if !topW.isAppOfArity ``Val.bool 1 then return false
    let b := topW.appArg!
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy (Lean.mkApp (Lean.mkConst ``Val.bool) b) rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_UNARY_NOT) #[P, om, n', s, c, argLit, b, rest, hc, hi, hst])

  | ``Op.BUILD_TUPLE =>
    let some n' ← splitFuel fuel 1 | return false
    if stkItems.length < opArg then return false
    let vs := (stkItems.take opArg).reverse
    let vsE := mkConsList valTy vs
    let rest := mkConsList valTy (stkItems.drop opArg) (some stkTail)
    let revVs ← mkAppM ``List.reverse #[vsE]
    let expectedStk ← mkAppM ``List.append #[revVs, rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    if let v0 :: vsTl := vs then
      let hne := mkApp3 (Lean.mkConst ``List.cons_ne_nil [Level.zero]) valTy v0 (mkConsList valTy vsTl)
      commit (mkAppN (Lean.mkConst ``runLoop_BUILD_TUPLE_ne) #[P, om, n', s, c, argLit, vsE, rest, hc, hi, hst, hlen, hne])
    else
      let tvM ← mkFreshExprMVar valTy
      let rtM ← mkFreshExprMVar rtTy
      let htupTgt ← mkEq (mkApp2 (Lean.mkConst ``mkTuple) vsE rt) (mkEOk rtTy valTy tvM rtM)
      let some htup ← findHyp htupTgt | return false
      commit (mkAppN (Lean.mkConst ``runLoop_BUILD_TUPLE)
        #[P, om, n', s, c, argLit, vsE, rest, ← instantiateMVars tvM, ← instantiateMVars rtM, hc, hi, hst, hlen, htup])

  | ``Op.BUILD_LIST =>
    let some n' ← splitFuel fuel 1 | return false
    if stkItems.length < opArg then return false
    let vs := (stkItems.take opArg).reverse
    let vsE := mkConsList valTy vs
    let rest := mkConsList valTy (stkItems.drop opArg) (some stkTail)
    let revVs ← mkAppM ``List.reverse #[vsE]
    let expectedStk ← mkAppM ``List.append #[revVs, rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_BUILD_LIST) #[P, om, n', s, c, argLit, vsE, rest, hc, hi, hst, hlen])

  | ``Op.JUMP_FORWARD =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_JUMP_FORWARD) #[P, om, n', s, c, argLit, hc, hi])

  | ``Op.POP_JUMP_IF_FALSE =>
    let some n' ← splitFuel fuel 1 | return false
    let top :: restItems := stkItems | return false
    let topW ← reduceStruct top
    if !topW.isAppOfArity ``Val.bool 1 then return false
    let bExpr := topW.appArg!
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy (Lean.mkApp (Lean.mkConst ``Val.bool) bExpr) rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    if let some _b ← evalBool? bExpr then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_FALSE) #[P, om, n', s, c, argLit, bExpr, rest, hc, hi, hst])
    else if let some hb ← findHyp (← mkEq bExpr (Lean.mkConst ``Bool.true)) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_FALSE_eq) #[P, om, n', s, c, argLit, bExpr, Lean.mkConst ``Bool.true, rest, hc, hi, hst, hb])
    else if let some hb ← findHyp (← mkEq bExpr (Lean.mkConst ``Bool.false)) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_FALSE_eq) #[P, om, n', s, c, argLit, bExpr, Lean.mkConst ``Bool.false, rest, hc, hi, hst, hb])
    else
      return false

  | ``Op.POP_JUMP_IF_TRUE =>
    let some n' ← splitFuel fuel 1 | return false
    let top :: restItems := stkItems | return false
    let topW ← reduceStruct top
    if !topW.isAppOfArity ``Val.bool 1 then return false
    let bExpr := topW.appArg!
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy (Lean.mkApp (Lean.mkConst ``Val.bool) bExpr) rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    if let some _b ← evalBool? bExpr then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_TRUE) #[P, om, n', s, c, argLit, bExpr, rest, hc, hi, hst])
    else if let some hb ← findHyp (← mkEq bExpr (Lean.mkConst ``Bool.true)) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_TRUE_eq) #[P, om, n', s, c, argLit, bExpr, Lean.mkConst ``Bool.true, rest, hc, hi, hst, hb])
    else if let some hb ← findHyp (← mkEq bExpr (Lean.mkConst ``Bool.false)) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_TRUE_eq) #[P, om, n', s, c, argLit, bExpr, Lean.mkConst ``Bool.false, rest, hc, hi, hst, hb])
    else
      return false

  | ``Op.POP_JUMP_IF_NONE =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    if let some _isN ← evalValIsNone? v then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_NONE) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst])
    else if let some hv ← findHyp (← mkEq v (Lean.mkConst ``Val.none)) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_NONE_eq) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst, hv])
    else if let some hv ← findHyp (Lean.mkApp (Lean.mkConst ``Not) (← mkEq v (Lean.mkConst ``Val.none))) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_NONE_ne) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst, hv])
    else
      return false

  | ``Op.POP_JUMP_IF_NOT_NONE =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    if let some _isN ← evalValIsNone? v then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_NOT_NONE) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst])
    else if let some hv ← findHyp (← mkEq v (Lean.mkConst ``Val.none)) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_NOT_NONE_eq) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst, hv])
    else if let some hv ← findHyp (Lean.mkApp (Lean.mkConst ``Not) (← mkEq v (Lean.mkConst ``Val.none))) then
      commit (mkAppN (Lean.mkConst ``runLoop_POP_JUMP_IF_NOT_NONE_ne) #[P, om, n', s, c, argLit, v, rest, hc, hi, hst, hv])
    else
      return false

  | ``Op.PUSH_EXC_INFO =>
    let some n' ← splitFuel fuel 1 | return false
    let ev :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy ev rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_PUSH_EXC_INFO) #[P, om, n', s, c, argLit, ev, rest, hc, hi, hst])

  | ``Op.CHECK_EXC_MATCH =>
    let some n' ← splitFuel fuel 1 | return false
    let matchTy :: ev :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy matchTy (mkListCons valTy ev rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let rt1M ← mkFreshExprMVar rtTy
    let validTgt ← mkEq (mkApp2 (Lean.mkConst ``checkExceptTypeValid) matchTy rt)
      (mkEOk rtTy (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rt1M)
    if let some hvalid ← findHyp validTgt then
      let rt1 ← reduceStruct (← instantiateMVars rt1M)
      let matchedM ← mkFreshExprMVar boolTy
      let rt2M ← mkFreshExprMVar rtTy
      let matchTgt ← mkEq (mkAppN (Lean.mkConst ``givenMatches) #[ev, mkNatLit 8, matchTy, rt1])
        (mkEOk rtTy boolTy matchedM rt2M)
      let some hmatch ← findHyp matchTgt | return false
      let matched ← instantiateMVars matchedM
      let rt2 ← reduceStruct (← instantiateMVars rt2M)
      commit (mkAppN (Lean.mkConst ``runLoop_CHECK_EXC_MATCH_ok)
        #[P, om, n', s, c, argLit, matchTy, ev, matched, rest, rt1, rt2, hc, hi, hst, hvalid, hmatch])
    else
      let errVM ← mkFreshExprMVar valTy
      let rt1ErrM ← mkFreshExprMVar rtTy
      let validErrTgt ← mkEq (mkApp2 (Lean.mkConst ``checkExceptTypeValid) matchTy rt)
        (mkEErr rtTy (Lean.mkConst ``Unit) (mkExcErr errVM) rt1ErrM)
      let some hvalid ← findHyp validErrTgt | return false
      let errV ← instantiateMVars errVM
      let rt1 ← reduceStruct (← instantiateMVars rt1ErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c pc then
        commit (mkAppN (Lean.mkConst ``runLoop_CHECK_EXC_MATCH_err_caught)
          #[P, om, n', s, c, argLit, matchTy, ev, errV, rest, rt1, handler, level, lasti, hc, hi, hst, hhand, hvalid])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some hnone ← evalExcHandlerNone? c pc | return false
        commit (mkAppN (Lean.mkConst ``runLoop_CHECK_EXC_MATCH_err_uncaught_top)
          #[P, om, n', s, c, argLit, matchTy, ev, errV, rest, rt1, hc, hi, hst, hprev, hown, hnone, hvalid])

  | ``Op.POP_EXCEPT =>
    let some n' ← splitFuel fuel 1 | return false
    let prevExc :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy prevExc rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_POP_EXCEPT) #[P, om, n', s, c, argLit, prevExc, rest, hc, hi, hst])

  | ``Op.RERAISE =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    if opArg == 0 then
      let ev :: restItems := stkItems | return false
      let rest := mkConsList valTy restItems (some stkTail)
      let expectedStk := mkListCons valTy ev rest
      if !(← isDefEq flatStack expectedStk) then return false
      let hst ← mkEqRefl expectedStk
      if let some (handler, level, lasti, hhand) ← evalExcHandler c pc then
        commit (mkAppN (Lean.mkConst ``runLoop_RERAISE_0_caught)
          #[P, om, n', s, c, ev, rest, handler, level, lasti, hc, hi, hst, hhand])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some hnone ← evalExcHandlerNone? c pc | return false
        commit (mkAppN (Lean.mkConst ``runLoop_RERAISE_0_top)
          #[P, om, n', s, c, ev, rest, hc, hi, hst, hprev, hown, hnone])
    else if opArg == 1 then
      let ev :: mid :: restItems := stkItems | return false
      let midW ← reduceStruct mid
      if !midW.isAppOfArity ``Val.tagged 1 then return false
      let lastiPtr := midW.appArg!
      let rest := mkConsList valTy restItems (some stkTail)
      let expectedStk := mkListCons valTy ev (mkListCons valTy (Lean.mkApp (Lean.mkConst ``Val.tagged) lastiPtr) rest)
      if !(← isDefEq flatStack expectedStk) then return false
      let hst ← mkEqRefl expectedStk
      if let some (handler, level, lasti, hhand) ← evalExcHandler c pc then
        commit (mkAppN (Lean.mkConst ``runLoop_RERAISE_1_caught)
          #[P, om, n', s, c, ev, lastiPtr, rest, handler, level, lasti, hc, hi, hst, hhand])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some hnone ← evalExcHandlerNone? c pc | return false
        commit (mkAppN (Lean.mkConst ``runLoop_RERAISE_1_top)
          #[P, om, n', s, c, ev, lastiPtr, rest, hc, hi, hst, hprev, hown, hnone])
    else
      return false

  | ``Op.LOAD_GLOBAL =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_nmStr, nmLit, hname) ← evalNameAt c (opArg >>> 1) | return false
    let insE := mkInstr opName argLit
    let eLG := mkAppN (Lean.mkConst ``stepEnv) #[P, om, n', insE, pcLit]
    let mut frFields : Array Expr := #[]
    for i in [:10] do
      if i == 5 then
        frFields := frFields.push pcLit
      else
        frFields := frFields.push (← reduceStruct (.proj ``Frame i fr))
    let frAtPc := mkAppN (Lean.mkConst ``Frame.mk) frFields
    let nextBeg := mkNatLit (pc + 5)
    let regsBegFlat := mkAppN (Lean.mkConst ``Regs.mk) #[rt, frAtPc, prev, nextBeg]
    let regsBegRaw := mkApp (Lean.mkConst ``St.regs) (mkApp2 (Lean.mkConst ``beginInstr) (Lean.mkConst ``Op.LOAD_GLOBAL) s)
    let useFlat ← isDefEq regsBegFlat regsBegRaw
    let regsBeg := if useFlat then regsBegFlat else regsBegRaw
    let frRhs ← if useFlat then pure frAtPc else reduceStruct (mkApp (Lean.mkConst ``Regs.frame) regsBeg)
    let prevRhs ← if useFlat then pure prev else reduceStruct (mkApp (Lean.mkConst ``Regs.prev) regsBeg)
    let nextRhs ← if useFlat then pure nextBeg else reduceStruct (mkApp (Lean.mkConst ``Regs.next) regsBeg)
    let vM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let rhsOk := mkAppN (Lean.mkConst ``Regs.mk) #[rtM, frRhs, prevRhs, nextRhs]
    let okTgt ← mkEq (mkApp3 (Lean.mkConst ``PyLean.Bytecode.Uop.loadGlobal) eLG nmLit regsBeg) (mkEOk regsTy valTy vM rhsOk)
    if let some hglob ← findHyp okTgt then
      let v ← instantiateMVars vM
      let rt' ← reduceStruct (← instantiateMVars rtM)
      let pnullBit := opArg &&& 1
      let lhsPN ← mkAppM ``HAnd.hAnd #[argLit, mkNatLit 1]
      let hpnull ← mkEqRefl lhsPN
      let _ := hpnull
      if pnullBit == 0 then
        let hp0 ← mkEqRefl (mkNatLit 0)
        if ← isDefEq lhsPN (mkNatLit 0) then
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_GLOBAL_ok0) #[P, om, n', s, c, argLit, nmLit, v, rt', hc, hi, hp0, hname, hglob])
        else return false
      else
        let hp1 ← mkEqRefl (mkNatLit 1)
        if ← isDefEq lhsPN (mkNatLit 1) then
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_GLOBAL_ok1) #[P, om, n', s, c, argLit, nmLit, v, rt', hc, hi, hp1, hname, hglob])
        else return false
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let rhsErr := mkAppN (Lean.mkConst ``Regs.mk) #[rtErrM, frRhs, prevRhs, nextRhs]
      let errTgt ← mkEq (mkApp3 (Lean.mkConst ``PyLean.Bytecode.Uop.loadGlobal) eLG nmLit regsBeg)
        (mkEErr regsTy valTy (mkExcErr evM) rhsErr)
      let some hglob ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 4) then
        commit (mkAppN (Lean.mkConst ``runLoop_LOAD_GLOBAL_err_caught)
          #[P, om, n', s, c, argLit, nmLit, ev, rt', handler, level, lasti, hc, hi, hhand, hname, hglob])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some het ← proveEmptyExcTable? c | return false
        commit (mkAppN (Lean.mkConst ``runLoop_LOAD_GLOBAL_err)
          #[P, om, n', s, c, argLit, nmLit, ev, rt', hc, hi, hprev, hown, het, hname, hglob])

  | ``Op.LOAD_ATTR =>
    let some n' ← splitFuel fuel 1 | return false
    let owner :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy owner rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_, nmLit, hname) ← evalNameAt c (opArg >>> 1) | return false
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let attrBit := opArg &&& 1
    let lhsBit ← mkAppM ``HAnd.hAnd #[argLit, mkNatLit 1]
    if attrBit == 0 then
      if !(← isDefEq lhsBit (mkNatLit 0)) then return false
      let hbit ← mkEqRefl (mkNatLit 0)
      let valM ← mkFreshExprMVar valTy
      let rtM ← mkFreshExprMVar rtTy
      let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.getAttr) #[om, ctxE, owner, nmLit, rt])
        (mkEOk rtTy valTy valM rtM)
      if let some hattr ← findHyp okTgt then
        commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_plain_ok)
          #[P, om, n', s, c, argLit, nmLit, owner, ← instantiateMVars valM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hbit, hname, hattr])
      else
        let evM ← mkFreshExprMVar valTy
        let rtErrM ← mkFreshExprMVar rtTy
        let errTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.getAttr) #[om, ctxE, owner, nmLit, rt])
          (mkEErr rtTy valTy (mkExcErr evM) rtErrM)
        let some hattr ← findHyp errTgt | return false
        let ev ← instantiateMVars evM
        let rt' ← reduceStruct (← instantiateMVars rtErrM)
        if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 9) then
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_plain_err_caught)
            #[P, om, n', s, c, argLit, nmLit, owner, ev, rest, rt', handler, level, lasti, hc, hi, hst, hbit, hhand, hname, hattr])
        else if let some het ← proveEmptyExcTable? c then
          let some hprev ← isPrevEntryFrame prev | return false
          let some hown ← resolveOwnerThread fr | return false
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_plain_err)
            #[P, om, n', s, c, argLit, nmLit, owner, ev, rest, rt', hc, hi, hst, hbit, hprev, hown, het, hname, hattr])
        else
          let some hprev ← isPrevEntryFrame prev | return false
          let some hown ← resolveOwnerThread fr | return false
          let some hnone ← evalExcHandlerNone? c (pc + 9) | return false
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_plain_err_uncaught_top)
            #[P, om, n', s, c, argLit, nmLit, owner, ev, rest, rt', hc, hi, hst, hbit, hprev, hown, hnone, hname, hattr])
    else
      if !(← isDefEq lhsBit (mkNatLit 1)) then return false
      let hbit ← mkEqRefl (mkNatLit 1)
      let fnM ← mkFreshExprMVar valTy
      let selfM ← mkFreshExprMVar valTy
      let rtM ← mkFreshExprMVar rtTy
      let pairTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) valTy valTy
      let pairE := mkApp4 (Lean.mkConst ``Prod.mk [Level.zero, Level.zero]) valTy valTy fnM selfM
      let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.getMethod) #[om, ctxE, owner, nmLit, rt])
        (mkEOk rtTy pairTy pairE rtM)
      if let some hmeth ← findHyp okTgt then
        commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_method_ok)
          #[P, om, n', s, c, argLit, nmLit, owner, ← instantiateMVars fnM, ← instantiateMVars selfM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hbit, hname, hmeth])
      else
        let evM ← mkFreshExprMVar valTy
        let rtErrM ← mkFreshExprMVar rtTy
        let errTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.getMethod) #[om, ctxE, owner, nmLit, rt])
          (mkEErr rtTy pairTy (mkExcErr evM) rtErrM)
        let some hmeth ← findHyp errTgt | return false
        let ev ← instantiateMVars evM
        let rt' ← reduceStruct (← instantiateMVars rtErrM)
        if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 9) then
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_method_err_caught)
            #[P, om, n', s, c, argLit, nmLit, owner, ev, rest, rt', handler, level, lasti, hc, hi, hst, hbit, hhand, hname, hmeth])
        else
          let some hprev ← isPrevEntryFrame prev | return false
          let some hown ← resolveOwnerThread fr | return false
          let some het ← proveEmptyExcTable? c | return false
          commit (mkAppN (Lean.mkConst ``runLoop_LOAD_ATTR_method_err)
            #[P, om, n', s, c, argLit, nmLit, owner, ev, rest, rt', hc, hi, hst, hbit, hprev, hown, het, hname, hmeth])

  | ``Op.BINARY_OP =>
    let some n' ← splitFuel fuel 1 | return false
    let r :: l :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy r (mkListCons valTy l rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.binaryOp) #[om, ctxE, argLit, l, r, rt])
      (mkEOk rtTy valTy resM rtM)
    if let some hbin ← findHyp okTgt then
      commit (mkAppN (Lean.mkConst ``runLoop_BINARY_OP_ok)
        #[P, om, n', s, c, argLit, l, r, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hbin])
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let errTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.binaryOp) #[om, ctxE, argLit, l, r, rt])
        (mkEErr rtTy valTy (mkExcErr evM) rtErrM)
      let some hbin ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 5) then
        commit (mkAppN (Lean.mkConst ``runLoop_BINARY_OP_err_caught)
          #[P, om, n', s, c, argLit, l, r, ev, rest, rt', handler, level, lasti, hc, hi, hst, hhand, hbin])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some het ← proveEmptyExcTable? c | return false
        commit (mkAppN (Lean.mkConst ``runLoop_BINARY_OP_err)
          #[P, om, n', s, c, argLit, l, r, ev, rest, rt', hc, hi, hst, hprev, hown, het, hbin])

  | ``Op.COMPARE_OP =>
    let some n' ← splitFuel fuel 1 | return false
    let r :: l :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy r (mkListCons valTy l rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``evalCompareOp) #[om, ctxE, argLit, l, r, rt])
      (mkEOk rtTy valTy resM rtM)
    if let some hcmp ← findHyp okTgt then
      commit (mkAppN (Lean.mkConst ``runLoop_COMPARE_OP_ok)
        #[P, om, n', s, c, argLit, l, r, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hcmp])
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let errTgt ← mkEq (mkAppN (Lean.mkConst ``evalCompareOp) #[om, ctxE, argLit, l, r, rt])
        (mkEErr rtTy valTy (mkExcErr evM) rtErrM)
      let some hcmp ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 1) then
        commit (mkAppN (Lean.mkConst ``runLoop_COMPARE_OP_err_caught)
          #[P, om, n', s, c, argLit, l, r, ev, rest, rt', handler, level, lasti, hc, hi, hst, hhand, hcmp])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some het ← proveEmptyExcTable? c | return false
        commit (mkAppN (Lean.mkConst ``runLoop_COMPARE_OP_err)
          #[P, om, n', s, c, argLit, l, r, ev, rest, rt', hc, hi, hst, hprev, hown, het, hcmp])

  | ``Op.TO_BOOL =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let bM ← mkFreshExprMVar boolTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp4 (Lean.mkConst ``ObjModel.isTrue) om ctxE v rt) (mkEOk rtTy boolTy bM rtM)
    if let some htb ← findHyp okTgt then
      commit (mkAppN (Lean.mkConst ``runLoop_TO_BOOL_ok)
        #[P, om, n', s, c, argLit, v, ← instantiateMVars bM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, htb])
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let errTgt ← mkEq (mkApp4 (Lean.mkConst ``ObjModel.isTrue) om ctxE v rt) (mkEErr rtTy boolTy (mkExcErr evM) rtErrM)
      let some htb ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 3) then
        commit (mkAppN (Lean.mkConst ``runLoop_TO_BOOL_err_caught)
          #[P, om, n', s, c, argLit, v, ev, rest, rt', handler, level, lasti, hc, hi, hst, hhand, htb])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some het ← proveEmptyExcTable? c | return false
        commit (mkAppN (Lean.mkConst ``runLoop_TO_BOOL_err)
          #[P, om, n', s, c, argLit, v, ev, rest, rt', hc, hi, hst, hprev, hown, het, htb])

  | ``Op.UNARY_NEGATIVE =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp4 (Lean.mkConst ``ObjModel.negative) om ctxE v rt) (mkEOk rtTy valTy resM rtM)
    if let some hneg ← findHyp okTgt then
      commit (mkAppN (Lean.mkConst ``runLoop_UNARY_NEGATIVE_ok)
        #[P, om, n', s, c, argLit, v, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hneg])
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let errTgt ← mkEq (mkApp4 (Lean.mkConst ``ObjModel.negative) om ctxE v rt) (mkEErr rtTy valTy (mkExcErr evM) rtErrM)
      let some hneg ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c pc then
        commit (mkAppN (Lean.mkConst ``runLoop_UNARY_NEGATIVE_err_caught)
          #[P, om, n', s, c, argLit, v, ev, rest, rt', handler, level, lasti, hc, hi, hst, hhand, hneg])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some het ← proveEmptyExcTable? c | return false
        commit (mkAppN (Lean.mkConst ``runLoop_UNARY_NEGATIVE_err)
          #[P, om, n', s, c, argLit, v, ev, rest, rt', hc, hi, hst, hprev, hown, het, hneg])

  | ``Op.UNARY_INVERT =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp4 (Lean.mkConst ``ObjModel.invert) om ctxE v rt)
      (mkEOk rtTy valTy resM rtM)
    let some hinv ← findHyp okTgt | return false
    let res ← instantiateMVars resM
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_UNARY_INVERT_ok)
      #[P, om, n', s, c, argLit, v, res, rest, rt', hc, hi, hst, hinv])

  | ``Op.CONTAINS_OP =>
    let some n' ← splitFuel fuel 1 | return false
    let r :: l :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy r (mkListCons valTy l rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let bM ← mkFreshExprMVar boolTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp5 (Lean.mkConst ``ObjModel.contains) om ctxE r l rt)
      (mkEOk rtTy boolTy bM rtM)
    let some hcont ← findHyp okTgt | return false
    let b ← instantiateMVars bM
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_CONTAINS_OP_ok)
      #[P, om, n', s, c, argLit, l, r, b, rest, rt', hc, hi, hst, hcont])

  | ``Op.STORE_SUBSCR =>
    let some n' ← splitFuel fuel 1 | return false
    let sub :: cont :: val :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy sub (mkListCons valTy cont (mkListCons valTy val rest))
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.setItem) #[om, ctxE, cont, sub, val, rt])
      (mkEOk rtTy (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some hset ← findHyp okTgt | return false
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_STORE_SUBSCR_ok)
      #[P, om, n', s, c, argLit, sub, cont, val, rest, rt', hc, hi, hst, hset])

  | ``Op.STORE_ATTR =>
    let some n' ← splitFuel fuel 1 | return false
    let owner :: val :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy owner (mkListCons valTy val rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_nmStr, nmLit, hname) ← evalNameAt c opArg | return false
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.setAttr) #[om, ctxE, owner, nmLit, val, rt])
      (mkEOk rtTy (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some hset ← findHyp okTgt | return false
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_STORE_ATTR_ok)
      #[P, om, n', s, c, argLit, nmLit, owner, val, rest, rt', hc, hi, hst, hname, hset])

  | ``Op.STORE_GLOBAL =>
    let some n' ← splitFuel fuel 1 | return false
    let val :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy val rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_nmStr, nmLit, hname) ← evalNameAt c opArg | return false
    let globE ← reduceStruct (Lean.mkApp (Lean.mkConst ``Frame.globals) fr)
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp4 (Lean.mkConst ``dictSetStr) globE nmLit val rt)
      (mkEOk rtTy (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some hset ← findHyp okTgt | return false
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_STORE_GLOBAL_ok)
      #[P, om, n', s, c, argLit, nmLit, val, rest, rt', hc, hi, hst, hname, hset])

  | ``Op.BUILD_SLICE =>
    let some n' ← splitFuel fuel 1 | return false
    if stkItems.length < opArg then return false
    let revList := stkItems.take opArg
    let vsList := revList.reverse
    let restItems := stkItems.drop opArg
    let vsE := mkConsList valTy vsList
    let rest := mkConsList valTy restItems (some stkTail)
    let revVs ← mkAppM ``List.reverse #[vsE]
    let expectedStk ← mkAppM ``List.append #[revVs, rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_BUILD_SLICE)
      #[P, om, n', s, c, argLit, vsE, rest, hc, hi, hst, hlen])

  | ``Op.UNPACK_SEQUENCE =>
    let some n' ← splitFuel fuel 1 | return false
    let seq :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy seq rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let itemsM ← mkFreshExprMVar listValTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``unpackIterable) #[om, ctxE, seq, argLit, mkOptionNone natTy, rt])
      (mkEOk rtTy listValTy itemsM rtM)
    let some hunp ← findHyp okTgt | return false
    let items ← instantiateMVars itemsM
    let rt' ← reduceStruct (← instantiateMVars rtM)
    let hlen ← mkEqRefl argLit
    commit (mkAppN (Lean.mkConst ``runLoop_UNPACK_SEQUENCE_ok)
      #[P, om, n', s, c, argLit, seq, items, rest, rt', hc, hi, hst, hunp, hlen])

  | ``Op.LOAD_SPECIAL =>
    let some n' ← splitFuel fuel 1 | return false
    let owner :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy owner rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let mM ← mkFreshExprMVar valTy
    let selfM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let pairTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) valTy valTy
    let optPairTy := mkApp (Lean.mkConst ``Option [Level.zero]) pairTy
    let pairE := mkApp4 (Lean.mkConst ``Prod.mk [Level.zero, Level.zero]) valTy valTy mM selfM
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.lookupSpecial) #[om, ctxE, owner, Lean.mkApp (Lean.mkConst ``specialName) argLit, rt])
      (mkEOk rtTy optPairTy (mkOptionSome pairTy pairE) rtM)
    let some hsp ← findHyp okTgt | return false
    let m ← instantiateMVars mM
    let self ← instantiateMVars selfM
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_LOAD_SPECIAL_ok)
      #[P, om, n', s, c, argLit, owner, m, self, rest, rt', hc, hi, hst, hsp])

  | ``Op.END_FOR =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_END_FOR)
      #[P, om, n', s, c, argLit, v, rest, hc, hi, hst])

  | ``Op.POP_ITER =>
    let some n' ← splitFuel fuel 1 | return false
    let a :: b :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy a (mkListCons valTy b rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_POP_ITER)
      #[P, om, n', s, c, argLit, a, b, rest, hc, hi, hst])

  | ``Op.CONVERT_VALUE =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let (omFn, thmName) :=
      if opArg == 1 then (``ObjModel.str, ``runLoop_CONVERT_VALUE_str_ok)
      else if opArg == 2 then (``ObjModel.repr, ``runLoop_CONVERT_VALUE_repr_ok)
      else (``ObjModel.ascii, ``runLoop_CONVERT_VALUE_ascii_ok)
    if opArg != 1 && opArg != 2 && opArg != 3 then return false
    let okTgt ← mkEq (mkApp4 (Lean.mkConst omFn) om ctxE v rt) (mkEOk rtTy valTy resM rtM)
    let some hconv ← findHyp okTgt | return false
    commit (mkAppN (Lean.mkConst thmName)
      #[P, om, n', s, c, v, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hconv])

  | ``Op.FORMAT_SIMPLE =>
    let some n' ← splitFuel fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let vW ← reduceStruct v
    if vW.isAppOfArity ``Val.str 1 then
      let sv := vW.appArg!
      let expectedStk := mkListCons valTy (Lean.mkApp (Lean.mkConst ``Val.str) sv) rest
      if !(← isDefEq flatStack expectedStk) then return false
      let hst ← mkEqRefl expectedStk
      commit (mkAppN (Lean.mkConst ``runLoop_FORMAT_SIMPLE_str)
        #[P, om, n', s, c, argLit, sv, rest, hc, hi, hst])
    else
      let expectedStk := mkListCons valTy v rest
      if !(← isDefEq flatStack expectedStk) then return false
      let hst ← mkEqRefl expectedStk
      let hnsTgt ← withLocalDeclD `sv strTy fun sv => do
        mkForallFVars #[sv] (Lean.mkApp (Lean.mkConst ``Not) (← mkEq v (Lean.mkApp (Lean.mkConst ``Val.str) sv)))
      let some hns ← findHyp hnsTgt | return false
      let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
      let resM ← mkFreshExprMVar valTy
      let rtM ← mkFreshExprMVar rtTy
      let okTgt ← mkEq (mkApp5 (Lean.mkConst ``ObjModel.format) om ctxE v (Lean.mkConst ``Val.null) rt)
        (mkEOk rtTy valTy resM rtM)
      let some hfmt ← findHyp okTgt | return false
      commit (mkAppN (Lean.mkConst ``runLoop_FORMAT_SIMPLE_other_ok)
        #[P, om, n', s, c, argLit, v, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hns, hfmt])

  | ``Op.BUILD_STRING =>
    let some n' ← splitFuel fuel 1 | return false
    if stkItems.length < opArg then return false
    let vs := (stkItems.take opArg).reverse
    let vsE := mkConsList valTy vs
    let rest := mkConsList valTy (stkItems.drop opArg) (some stkTail)
    let revVs ← mkAppM ``List.reverse #[vsE]
    let expectedStk ← mkAppM ``List.append #[revVs, rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    commit (mkAppN (Lean.mkConst ``runLoop_BUILD_STRING)
      #[P, om, n', s, c, argLit, vsE, rest, hc, hi, hst, hlen])

  | ``Op.BINARY_SLICE =>
    let some n' ← splitFuel fuel 1 | return false
    let stopV :: startV :: cont :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy stopV (mkListCons valTy startV (mkListCons valTy cont rest))
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let heapE := mkApp (Lean.mkConst ``Rt.heap) rt
    let slRef := Lean.mkApp (Lean.mkConst ``Val.ref) (mkApp (Lean.mkConst ``Array.size [Level.zero]) heapE)
    let slObj := mkApp3 (Lean.mkConst ``Obj.slice) startV stopV (Lean.mkConst ``Val.none)
    let rtSlice ← mkAppM ``Rt.mk #[
      ← mkAppM ``Array.push #[heapE, slObj],
      mkApp (Lean.mkConst ``Rt.out) rt, mkApp (Lean.mkConst ``Rt.excInfo) rt,
      mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt, mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
      mkApp (Lean.mkConst ``Rt.nextVersion) rt, mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
      mkApp (Lean.mkConst ``Rt.stackSpace) rt, mkApp (Lean.mkConst ``Rt.pendingExc) rt,
      mkApp (Lean.mkConst ``Rt.sameImmediate) rt, mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
      mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt, mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
      mkApp (Lean.mkConst ``Rt.cRecursionReached) rt, mkApp (Lean.mkConst ``Rt.profile) rt]
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp5 (Lean.mkConst ``ObjModel.getItem) om ctxE cont slRef rtSlice)
      (mkEOk rtTy valTy resM rtM)
    let some hget ← findHyp okTgt | return false
    commit (mkAppN (Lean.mkConst ``runLoop_BINARY_SLICE_ok)
      #[P, om, n', s, c, argLit, cont, startV, stopV, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hget])

  | ``Op.GET_ITER =>
    let some n' ← splitFuel fuel 1 | return false
    let o :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy o rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let insE := mkInstr opName argLit
    let eGI := mkAppN (Lean.mkConst ``stepEnv) #[P, om, n', insE, pcLit]
    let iterM ← mkFreshExprMVar valTy
    let idxM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let pairList := mkConsList valTy [iterM, idxM]
    let okTgt ← mkEq (mkApp4 (Lean.mkConst ``getIterStack) eGI c o rt) (mkEOk rtTy listValTy pairList rtM)
    let some hget ← findHyp okTgt | return false
    let iter ← instantiateMVars iterM
    let idx ← instantiateMVars idxM
    let rt' ← reduceStruct (← instantiateMVars rtM)
    commit (mkAppN (Lean.mkConst ``runLoop_GET_ITER_ok)
      #[P, om, n', s, c, argLit, o, iter, idx, rest, rt', hc, hi, hst, hget])

  | ``Op.FOR_ITER =>
    -- Stops cleanly at loop headers when no `virtualNext` step hypothesis is in context.
    let some n' ← splitFuel fuel 1 | return false
    let idx :: iter :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy idx (mkListCons valTy iter rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let insE := mkInstr opName argLit
    let eFI := mkAppN (Lean.mkConst ``stepEnv) #[P, om, n', insE, pcLit]
    let pairTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) valTy valTy
    let optPairTy := mkApp (Lean.mkConst ``Option [Level.zero]) pairTy
    let vM ← mkFreshExprMVar valTy
    let idx'M ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let pairE := mkApp4 (Lean.mkConst ``Prod.mk [Level.zero, Level.zero]) valTy valTy vM idx'M
    let nextTgt ← mkEq (mkApp4 (Lean.mkConst ``virtualNext) eFI iter idx rt)
      (mkEOk rtTy optPairTy (mkOptionSome pairTy pairE) rtM)
    if let some hnext ← findHyp nextTgt then
      let v ← instantiateMVars vM
      let idx' ← instantiateMVars idx'M
      let rt' ← reduceStruct (← instantiateMVars rtM)
      commit (mkAppN (Lean.mkConst ``runLoop_FOR_ITER_next)
        #[P, om, n', s, c, argLit, idx, iter, v, idx', rest, rt', hc, hi, hst, hnext])
    else
      let rtDoneM ← mkFreshExprMVar rtTy
      let doneTgt ← mkEq (mkApp4 (Lean.mkConst ``virtualNext) eFI iter idx rt)
        (mkEOk rtTy optPairTy (mkOptionNone pairTy) rtDoneM)
      let some hdone ← findHyp doneTgt | return false
      let rt' ← reduceStruct (← instantiateMVars rtDoneM)
      commit (mkAppN (Lean.mkConst ``runLoop_FOR_ITER_done)
        #[P, om, n', s, c, argLit, idx, iter, rest, rt', hc, hi, hst, hdone])

  | ``Op.JUMP_BACKWARD =>
    let some n' ← splitFuel fuel 1 | return false
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some hpend ← resolvePendingNull rt | return false
    commit (mkAppN (Lean.mkConst ``runLoop_JUMP_BACKWARD)
      #[P, om, n', s, c, argLit, hc, hi, hpend])

  | ``Op.RAISE_VARARGS =>
    if opArg != 1 then return false
    let some n' ← splitFuel fuel 1 | return false
    let exc :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy exc rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let evM ← mkFreshExprMVar valTy
    let rtErrM ← mkFreshExprMVar rtTy
    let raiseTgt ← mkEq (mkApp5 (Lean.mkConst ``doRaise) om ctxE exc (Lean.mkConst ``Val.null) rt)
      (mkEErr rtTy (Lean.mkConst ``Unit) (mkExcErr evM) rtErrM)
    let some hraise ← findHyp raiseTgt | return false
    let ev ← instantiateMVars evM
    let rt' ← reduceStruct (← instantiateMVars rtErrM)
    if let some (handler, level, lasti, hhand) ← evalExcHandler c pc then
      commit (mkAppN (Lean.mkConst ``runLoop_RAISE_VARARGS_1_caught)
        #[P, om, n', s, c, exc, ev, rest, rt', handler, level, lasti, hc, hi, hst, hhand, hraise])
    else
      let some hprev ← isPrevEntryFrame prev | return false
      let some hown ← resolveOwnerThread fr | return false
      let some het ← proveEmptyExcTable? c | return false
      commit (mkAppN (Lean.mkConst ``runLoop_RAISE_VARARGS_1)
        #[P, om, n', s, c, exc, ev, rest, rt', hc, hi, hst, hprev, hown, het, hraise])

  | ``Op.CALL =>
    let some n' ← splitFuel fuel 1 | return false
    if stkItems.length < opArg + 2 then return false
    let argsRevList := stkItems.take opArg
    let self := stkItems[opArg]!
    let callable := stkItems[opArg + 1]!
    let restItems := stkItems.drop (opArg + 2)
    let argsRev := mkConsList valTy argsRevList
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk ← mkAppM ``List.append #[argsRev, mkListCons valTy self (mkListCons valTy callable rest)]
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some hnotFn ← resolveNotFn callable rt | return false
    let pairValTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) valTy valTy
    let optPairTy := mkApp (Lean.mkConst ``Option [Level.zero]) pairValTy
    let neNullTy := Lean.mkApp (Lean.mkConst ``Not) (← mkEq self (Lean.mkConst ``Val.null))
    let nmTgt ← mkEq (mkApp2 (Lean.mkConst ``methodParts) callable rt) (mkEOk rtTy optPairTy (mkOptionNone pairValTy) rt)
    let hnoMeth ←
      if let some hne ← proveValNeNull self then
        pure (mkApp3 (Lean.mkConst ``Or.inl) neNullTy nmTgt hne)
      else
        let some hnm ← findHyp nmTgt | return false
        pure (mkApp3 (Lean.mkConst ``Or.inr) neNullTy nmTgt hnm)
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let argsPos := mkApp2 (Lean.mkConst ``withSelf) self (← mkAppM ``List.reverse #[argsRev])
    let nilStr := mkListNil strTy
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.call) #[om, ctxE, callable, argsPos, nilStr, rt])
      (mkEOk rtTy valTy resM rtM)
    if let some hcall ← findHyp okTgt then
      let res ← instantiateMVars resM
      let rt' ← reduceStruct (← instantiateMVars rtM)
      let some hpend ← resolvePendingNull rt' | return false
      commit (mkAppN (Lean.mkConst ``runLoop_CALL_ext_ok)
        #[P, om, n', s, c, argLit, argsRev, self, callable, res, rest, rt', hc, hi, hst, hlen, hnoMeth, hnotFn, hcall, hpend])
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let errTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.call) #[om, ctxE, callable, argsPos, nilStr, rt])
        (mkEErr rtTy valTy (mkExcErr evM) rtErrM)
      let some hcall ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 3) then
        commit (mkAppN (Lean.mkConst ``runLoop_CALL_ext_err_caught)
          #[P, om, n', s, c, argLit, argsRev, self, callable, ev, rest, rt', handler, level, lasti, hc, hi, hst, hlen, hhand, hnoMeth, hnotFn, hcall])
      else if let some het ← proveEmptyExcTable? c then
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        commit (mkAppN (Lean.mkConst ``runLoop_CALL_ext_err)
          #[P, om, n', s, c, argLit, argsRev, self, callable, ev, rest, rt', hc, hi, hst, hlen, hprev, hown, het, hnoMeth, hnotFn, hcall])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some hnone ← evalExcHandlerNone? c (pc + 3) | return false
        commit (mkAppN (Lean.mkConst ``runLoop_CALL_ext_err_uncaught_top)
          #[P, om, n', s, c, argLit, argsRev, self, callable, ev, rest, rt', hc, hi, hst, hlen, hprev, hown, hnone, hnoMeth, hnotFn, hcall])

  | ``Op.CALL_KW =>
    let some n' ← splitFuel fuel 1 | return false
    if stkItems.length < opArg + 3 then return false
    let kwv := stkItems[0]!
    let argsRevList := (stkItems.drop 1).take opArg
    let self := stkItems[opArg + 1]!
    let callable := stkItems[opArg + 2]!
    let restItems := stkItems.drop (opArg + 3)
    let argsRev := mkConsList valTy argsRevList
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy kwv (← mkAppM ``List.append #[argsRev, mkListCons valTy self (mkListCons valTy callable rest)])
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let kwM ← mkFreshExprMVar (Lean.mkApp (Lean.mkConst ``List [Level.zero]) strTy)
    let kwTgt ← mkEq (mkApp2 (Lean.mkConst ``kwNames) kwv rt)
      (mkEOk rtTy (Lean.mkApp (Lean.mkConst ``List [Level.zero]) strTy) kwM rt)
    let some hkw ← findHyp kwTgt | return false
    let kw ← instantiateMVars kwM
    let some hnotFn ← resolveNotFn callable rt | return false
    let pairValTy := mkApp2 (Lean.mkConst ``Prod [Level.zero, Level.zero]) valTy valTy
    let optPairTy := mkApp (Lean.mkConst ``Option [Level.zero]) pairValTy
    let neNullTy := Lean.mkApp (Lean.mkConst ``Not) (← mkEq self (Lean.mkConst ``Val.null))
    let nmTgt ← mkEq (mkApp2 (Lean.mkConst ``methodParts) callable rt) (mkEOk rtTy optPairTy (mkOptionNone pairValTy) rt)
    let hnoMeth ←
      if let some hne ← proveValNeNull self then
        pure (mkApp3 (Lean.mkConst ``Or.inl) neNullTy nmTgt hne)
      else
        let some hnm ← findHyp nmTgt | return false
        pure (mkApp3 (Lean.mkConst ``Or.inr) neNullTy nmTgt hnm)
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let argsPos := mkApp2 (Lean.mkConst ``withSelf) self (← mkAppM ``List.reverse #[argsRev])
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.call) #[om, ctxE, callable, argsPos, kw, rt])
      (mkEOk rtTy valTy resM rtM)
    if let some hcall ← findHyp okTgt then
      commit (mkAppN (Lean.mkConst ``runLoop_CALL_KW_ext_ok)
        #[P, om, n', s, c, argLit, kwv, argsRev, self, callable, ← instantiateMVars resM, kw, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hlen, hkw, hnoMeth, hnotFn, hcall])
    else
      let evM ← mkFreshExprMVar valTy
      let rtErrM ← mkFreshExprMVar rtTy
      let errTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.call) #[om, ctxE, callable, argsPos, kw, rt])
        (mkEErr rtTy valTy (mkExcErr evM) rtErrM)
      let some hcall ← findHyp errTgt | return false
      let ev ← instantiateMVars evM
      let rt' ← reduceStruct (← instantiateMVars rtErrM)
      if let some (handler, level, lasti, hhand) ← evalExcHandler c (pc + 3) then
        commit (mkAppN (Lean.mkConst ``runLoop_CALL_KW_ext_err_caught)
          #[P, om, n', s, c, argLit, kwv, argsRev, self, callable, ev, kw, rest, rt', handler, level, lasti, hc, hi, hst, hlen, hhand, hkw, hnoMeth, hnotFn, hcall])
      else
        let some hprev ← isPrevEntryFrame prev | return false
        let some hown ← resolveOwnerThread fr | return false
        let some het ← proveEmptyExcTable? c | return false
        commit (mkAppN (Lean.mkConst ``runLoop_CALL_KW_ext_err)
          #[P, om, n', s, c, argLit, kwv, argsRev, self, callable, ev, kw, rest, rt', hc, hi, hst, hlen, hprev, hown, het, hkw, hnoMeth, hnotFn, hcall])

  | ``Op.IMPORT_NAME =>
    let some n' ← splitFuel fuel 1 | return false
    let fromlist :: level :: restItems := stkItems | return false
    if (opArg &&& 2) == 0 then return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy fromlist (mkListCons valTy level rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_, nmLit, hname) ← evalNameAt c (opArg >>> 2) | return false
    let heager ← mkEqRefl (Lean.mkConst ``Bool.false)
    let mut frFields : Array Expr := #[]
    for i in [:10] do
      if i == 5 then
        frFields := frFields.push pcLit
      else
        frFields := frFields.push (← reduceStruct (.proj ``Frame i fr))
    let frAtPc := mkAppN (Lean.mkConst ``Frame.mk) frFields
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.importName) #[om, ctxE, frAtPc, nmLit, fromlist, level, rt])
      (mkEOk rtTy valTy resM rtM)
    let some himp ← findHyp okTgt | return false
    commit (mkAppN (Lean.mkConst ``runLoop_IMPORT_NAME_eager_ok)
      #[P, om, n', s, c, argLit, nmLit, fromlist, level, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hname, heager, himp])

  | ``Op.IMPORT_FROM =>
    let some n' ← splitFuel fuel 1 | return false
    let from_ :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy from_ rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_, nmLit, hname) ← evalNameAt c opArg | return false
    let notLazyTgt ← mkEq (mkApp3 (Lean.mkConst ``ObjModel.isLazyImport) om from_ rt)
      (mkEOk rtTy boolTy (Lean.mkConst ``Bool.false) rt)
    let some hnotlazy ← findHyp notLazyTgt | return false
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkApp5 (Lean.mkConst ``ObjModel.importFrom) om ctxE from_ nmLit rt)
      (mkEOk rtTy valTy resM rtM)
    let some himp ← findHyp okTgt | return false
    commit (mkAppN (Lean.mkConst ``runLoop_IMPORT_FROM_eager_ok)
      #[P, om, n', s, c, argLit, nmLit, from_, ← instantiateMVars resM, rest, ← reduceStruct (← instantiateMVars rtM), hc, hi, hst, hname, hnotlazy, himp])

  | ``Op.CALL_FUNCTION_EX =>
    let some n' ← splitFuel fuel 1 | return false
    let kwargs :: callargs :: selfOrNull :: func :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy kwargs (mkListCons valTy callargs (mkListCons valTy selfOrNull (mkListCons valTy func rest)))
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let tupTgt ← mkEq (mkApp2 (Lean.mkConst ``isExactTuple) callargs rt)
      (mkEOk rtTy boolTy (Lean.mkConst ``Bool.true) rt)
    let some htup ← findHyp tupTgt | return false
    let some hnotFn ← resolveNotFn func rt | return false
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let resM ← mkFreshExprMVar valTy
    let rtM ← mkFreshExprMVar rtTy
    let okTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.callDict) #[om, ctxE, func, callargs, kwargs, rt])
      (mkEOk rtTy valTy resM rtM)
    let some hcall ← findHyp okTgt | return false
    let rt' ← reduceStruct (← instantiateMVars rtM)
    let some hpend ← resolvePendingNull rt' | return false
    commit (mkAppN (Lean.mkConst ``runLoop_CALL_FUNCTION_EX_ok)
      #[P, om, n', s, c, argLit, func, selfOrNull, callargs, kwargs, ← instantiateMVars resM, rest, rt', hc, hi, hst, htup, hnotFn, hcall, hpend])

  | ``Op.LOAD_SUPER_ATTR =>
    let some n' ← splitFuel fuel 1 | return false
    let slf :: cls :: gs :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy slf (mkListCons valTy cls (mkListCons valTy gs rest))
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some (_, nmLit, hname) ← evalNameAt c (opArg >>> 2) | return false
    let ctxE := mkApp3 (Lean.mkConst ``evalCtx) P om n'
    let pairArgs := mkConsList valTy [cls, slf]
    let nilArgs := Lean.mkApp (Lean.mkConst ``List.nil [Level.zero]) valTy
    let argsCond ←
      if (opArg &&& 2) != 0 then
        pure pairArgs
      else
        let bitNe ← mkAppM ``bne #[← mkAppM ``HAnd.hAnd #[argLit, mkNatLit 2], mkNatLit 0]
        let isSup ← mkAppM ``BEq.beq #[gs, Lean.mkApp (Lean.mkConst ``Val.cls) (mkStrLit "super")]
        let condE ← mkAppM ``Bool.or #[bitNe, isSup]
        mkAppM ``ite #[condE, pairArgs, nilArgs]
    let supM ← mkFreshExprMVar valTy
    let rt1M ← mkFreshExprMVar rtTy
    let nilStrs := Lean.mkApp (Lean.mkConst ``List.nil [Level.zero]) strTy
    let supTgt ← mkEq (mkAppN (Lean.mkConst ``ObjModel.call) #[om, ctxE, gs, argsCond, nilStrs, rt])
      (mkEOk rtTy valTy supM rt1M)
    let hsupOpt ← findHyp supTgt
    let hsupOpt2 ← match hsupOpt with
      | some h => pure (some h)
      | none =>
        if (opArg &&& 2) != 0 then
          let bitNe ← mkAppM ``bne #[← mkAppM ``HAnd.hAnd #[argLit, mkNatLit 2], mkNatLit 0]
          let isSup ← mkAppM ``BEq.beq #[gs, Lean.mkApp (Lean.mkConst ``Val.cls) (mkStrLit "super")]
          let condE ← mkAppM ``Bool.or #[bitNe, isSup]
          let argsUnred ← mkAppM ``ite #[condE, pairArgs, nilArgs]
          let supTgt2 ← mkEq (mkAppN (Lean.mkConst ``ObjModel.call) #[om, ctxE, gs, argsUnred, nilStrs, rt])
            (mkEOk rtTy valTy supM rt1M)
          findHyp supTgt2
        else
          pure none
    let some hsup := hsupOpt2 | return false
    let sup ← instantiateMVars supM
    let rt1 ← reduceStruct (← instantiateMVars rt1M)
    let attrM ← mkFreshExprMVar valTy
    let rt2M ← mkFreshExprMVar rtTy
    let attrTgt ← mkEq (mkApp5 (Lean.mkConst ``ObjModel.getAttr) om ctxE sup nmLit rt1)
      (mkEOk rtTy valTy attrM rt2M)
    let some hattr ← findHyp attrTgt | return false
    let attr ← instantiateMVars attrM
    let rt2 ← reduceStruct (← instantiateMVars rt2M)
    let attrBit := opArg &&& 1
    if attrBit == 0 then
      let hbit ← mkEqRefl (mkNatLit 0)
      commit (mkAppN (Lean.mkConst ``runLoop_LOAD_SUPER_ATTR_attr_ok)
        #[P, om, n', s, c, argLit, nmLit, gs, cls, slf, sup, attr, rest, rt1, rt2, hc, hi, hst, hname, hbit, hsup, hattr])
    else
      let hbit ← mkEqRefl (mkNatLit 1)
      commit (mkAppN (Lean.mkConst ``runLoop_LOAD_SUPER_ATTR_method_ok)
        #[P, om, n', s, c, argLit, nmLit, gs, cls, slf, sup, attr, rest, rt1, rt2, hc, hi, hst, hname, hbit, hsup, hattr])

  | ``Op.RETURN_VALUE =>
    let v :: restItems := stkItems | return false
    let rest := mkConsList valTy restItems (some stkTail)
    let expectedStk := mkListCons valTy v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let hst ← mkEqRefl expectedStk
    let hi ← mkEqRefl (mkOptionSome (Lean.mkConst ``Instr) (mkInstr opName argLit))
    let some hown ← resolveOwnerThread fr | return false
    if let some hprev ← isPrevEntryFrame prev then
      let some n' ← splitFuel fuel 2 | return false
      let tcM ← mkFreshExprMVar codeTy
      let trGet ← mkGetElem? (Lean.mkConst ``Program) codeTy natTy P (mkNatLit 0)
      let some htr ← findHyp (← mkEq trGet (mkOptionSome codeTy tcM)) | return false
      let tc ← instantiateMVars tcM
      let exitGet ← mkGetElem? (mkApp (Lean.mkConst ``Array [Level.zero]) (Lean.mkConst ``Instr)) (Lean.mkConst ``Instr) natTy
        (mkApp (Lean.mkConst ``Code.instrs) tc) (mkNatLit 1)
      let exitVal := mkOptionSome (Lean.mkConst ``Instr) (mkInstr ``Op.INTERPRETER_EXIT (mkNatLit 0))
      if !(← isDefEq exitGet exitVal) then return false
      let htri ← mkEqRefl exitVal
      commit (mkAppN (Lean.mkConst ``runLoop_RETURN_VALUE_top)
        #[P, om, n', s, c, tc, argLit, v, rest, htr, htri, hc, hi, hst, hprev, hown])
    else
      let prevW ← reduceStruct prev
      if prevW.isAppOfArity ``List.cons 3 then
        let some n' ← splitFuel fuel 1 | return false
        let caller := prevW.getArg! 1
        let prevRest := prevW.getArg! 2
        let hprev ← mkEqRefl prevW
        commit (mkAppN (Lean.mkConst ``runLoop_RETURN_VALUE_caller)
          #[P, om, n', s, c, argLit, v, rest, caller, prevRest, hc, hi, hst, hprev, hown])
      else
        return false

  | _ => return false

/-- Perform a single WP step (`evalFrame` entry or one `runLoop` instruction) with flat state normalization. -/
syntax "bytecode_wp_step" : tactic

elab_rules : tactic
  | `(tactic| bytecode_wp_step) => withMainContext do
    let g ← getMainGoal
    let tgt := (← instantiateMVars (← g.getType)).consumeMData
    let some (_, lhs, rhs) := tgt.eq?
      | throwError "bytecode_wp_step: goal is not an equality"
    let lhs := lhs.consumeMData
    if lhs.isAppOfArity ``PyLean.Bytecode.evalFrame 6 then
      let ok ← stepEvalFrame g lhs rhs
      if !ok then throwError "bytecode_wp_step: could not advance evalFrame"
    else if lhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
      let ok ← stepRunLoop g lhs rhs
      if !ok then throwError "bytecode_wp_step: could not advance runLoop"
    else if ← isDefEq lhs rhs then
      g.assign (← mkEqRefl lhs)
      replaceMainGoal []
    else
      throwError "bytecode_wp_step: LHS is neither evalFrame nor runLoop"

/-- Advance `evalFrame`/`runLoop` goals up to `maxSteps` (or unboundedly when omitted) using
`bytecode_wp_step`. Stops cleanly on branches or when done. -/
syntax "bytecode_wp" (ppSpace num)? : tactic

elab_rules : tactic
  | `(tactic| bytecode_wp) => do
    let mut fuel : Nat := 512
    while fuel > 0 do
      fuel := fuel - 1
      let goals ← getGoals
      if goals.isEmpty then break
      let progressed ← withMainContext do
        let g ← getMainGoal
        let tgt := (← instantiateMVars (← g.getType)).consumeMData
        match tgt.eq? with
        | some (_, lhs, rhs) =>
          let lhs := lhs.consumeMData
          if lhs.isAppOfArity ``PyLean.Bytecode.evalFrame 6 then
            stepEvalFrame g lhs rhs
          else if lhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
            stepRunLoop g lhs rhs
          else if ← isDefEq lhs rhs then
            g.assign (← mkEqRefl lhs)
            replaceMainGoal []
            pure true
          else
            pure false
        | none => pure false
      if !progressed then break
  | `(tactic| bytecode_wp $nLit:num) => do
    let mut fuel : Nat := nLit.getNat
    while fuel > 0 do
      fuel := fuel - 1
      let goals ← getGoals
      if goals.isEmpty then break
      let progressed ← withMainContext do
        let g ← getMainGoal
        let tgt := (← instantiateMVars (← g.getType)).consumeMData
        match tgt.eq? with
        | some (_, lhs, rhs) =>
          let lhs := lhs.consumeMData
          if lhs.isAppOfArity ``PyLean.Bytecode.evalFrame 6 then
            stepEvalFrame g lhs rhs
          else if lhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
            stepRunLoop g lhs rhs
          else if ← isDefEq lhs rhs then
            g.assign (← mkEqRefl lhs)
            replaceMainGoal []
            pure true
          else
            pure false
        | none => pure false
      if !progressed then break

end PyLean.Bytecode.WP
