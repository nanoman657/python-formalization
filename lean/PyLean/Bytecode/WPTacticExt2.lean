import Lean
import PyLean.Bytecode.WPTacticExt
import PyLean.Bytecode.WPExt2

/-!
`PyLean.Bytecode.WPTacticExt2` — Extension tactic `bytecode_wp_v4` alternating
`bytecode_wp_v3` (86 opcodes) with `stepRunLoopExt2` (`RAISE_VARARGS` 0/2,
`BINARY_SLICE` `∀ ctx` ok/err, `STORE_SLICE`, `CALL_INTRINSIC_2`,
`LOAD_BUILD_CLASS`, and `RETURN_GENERATOR`), without modifying frozen files.
-/

namespace PyLean.Bytecode.WP

open Lean Meta Elab Tactic
open PyLean.Bytecode
open PyLean.Bytecode.Uop

private def valTy2 : Expr := Lean.mkConst ``Val
private def rtTy2 : Expr := Lean.mkConst ``Rt
private def errTy2 : Expr := Lean.mkConst ``Err
private def codeTy2 : Expr := Lean.mkConst ``Code
private def natTy2 : Expr := Lean.mkConst ``Nat
private def boolTy2 : Expr := Lean.mkConst ``Bool
private def strTy2 : Expr := Lean.mkConst ``String
private def funcObjTy2 : Expr := Lean.mkConst ``FuncObj
private def listValTy2 : Expr := Lean.mkApp (Lean.mkConst ``List [Level.zero]) valTy2

private def mkEOk2 (σ α val s : Expr) : Expr :=
  mkAppN (Lean.mkConst ``EStateM.Result.ok [Level.zero]) #[errTy2, σ, α, val, s]

private def mkEErr2 (σ α err s : Expr) : Expr :=
  mkAppN (Lean.mkConst ``EStateM.Result.error [Level.zero]) #[errTy2, σ, α, err, s]

private def mkExcErr2 (ev : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``Err.exc) ev

private def mkNil2 (ty : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``List.nil [Level.zero]) ty

private def mkCons2 (ty h t : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``List.cons [Level.zero]) ty h t

private def mkList2 (ty : Expr) (xs : List Expr) (tail? : Option Expr := none) : Expr :=
  xs.foldr (mkCons2 ty) (tail?.getD (mkNil2 ty))

private def mkAppend2 (ty a b : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``List.append [Level.zero]) ty a b

private def mkSome2 (ty x : Expr) : Expr :=
  mkApp2 (Lean.mkConst ``Option.some [Level.zero]) ty x

private def mkNone2 (ty : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``Option.none [Level.zero]) ty

private def mkInstr2 (opName : Name) (argLit : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``Instr.mk) (Lean.mkConst opName) argLit (mkNil2 valTy2)

private def mkGetElem2 (arr idx : Expr) : MetaM Expr :=
  mkAppM ``GetElem?.getElem? #[arr, idx]

private def structProjExt2? : Name → Option (Name × Nat)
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
  | ``Rt.pendingExc => some (``Rt, 8)
  | _ => none

private partial def reduceStruct2 (e : Expr) : MetaM Expr := do
  let e ← whnfCore e
  match e with
  | .letE _ _ val body _ => reduceStruct2 (body.instantiate1 val)
  | .proj sName idx inner =>
    let inner' ← reduceStruct2 inner
    if let some r ← reduceProj? (.proj sName idx inner') then
      reduceStruct2 r
    else
      return .proj sName idx inner'
  | _ =>
    if let some fn := e.getAppFn.constName? then
      if e.getAppNumArgs == 1 then
        if let some (sName, idx) := structProjExt2? fn then
          let inner' ← reduceStruct2 e.appArg!
          if let some r ← reduceProj? (.proj sName idx inner') then
            return (← reduceStruct2 r)
          else
            return .proj sName idx inner'
    return e

private partial def evalNat2? (e : Expr) : MetaM (Option Nat) := do
  let e ← reduceStruct2 e
  if let some n := e.rawNatLit? then return some n
  if e.isAppOfArity ``HAdd.hAdd 6 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat2? args[4]!, ← evalNat2? args[5]!) then
      return some (a + b)
  if e.isAppOfArity ``Nat.add 2 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNat2? args[0]!, ← evalNat2? args[1]!) then
      return some (a + b)
  if !e.hasFVar && !e.hasMVar then
    let w ← whnf e
    if let some n := w.rawNatLit? then return some n
  (Meta.evalNat e).run

private partial def evalStack2 (e : Expr) : MetaM (List Expr × Expr) := do
  let e ← reduceStruct2 e
  if e.isAppOfArity ``List.cons 3 then
    let args := e.getAppArgs
    let (tl, rest) ← evalStack2 args[2]!
    return (args[1]! :: tl, rest)
  else if e.isAppOfArity ``List.nil 1 then
    return ([], e)
  else if e.isAppOfArity ``List.append 3 then
    let args := e.getAppArgs
    let (lhs, ltail) ← evalStack2 args[1]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← evalStack2 args[2]!
      return (lhs ++ rhs, rtail)
    return ([], e)
  else if e.isAppOfArity ``HAppend.hAppend 6 then
    let args := e.getAppArgs
    let (lhs, ltail) ← evalStack2 args[4]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← evalStack2 args[5]!
      return (lhs ++ rhs, rtail)
    return ([], e)
  else
    return ([], e)

private partial def splitFuel2 (fuel : Expr) (k : Nat) : MetaM (Option Expr) := do
  if k == 0 then return some fuel
  let f ← reduceStruct2 fuel
  if f.isAppOfArity ``HAdd.hAdd 6 then
    let args := f.getAppArgs
    if let some m ← evalNat2? args[5]! then
      if m ≥ k then
        let rem := m - k
        if rem == 0 then return some args[4]!
        return some (← mkAppM ``HAdd.hAdd #[args[4]!, mkNatLit rem])
  if f.isAppOfArity ``Nat.succ 1 then
    return (← splitFuel2 f.appArg! (k - 1))
  if let some m ← evalNat2? f then
    if m ≥ k then return some (mkNatLit (m - k))
  return none

private def eqLhsHead2? (e : Expr) : Option Name :=
  match e.eq? with
  | some (_, lhs, _) => lhs.getAppFn.constName?
  | none => none

private def findHyp2 (target : Expr) : MetaM (Option Expr) := do
  let lctx ← getLCtx
  let tgtEq? := target.eq?
  let tgtHead := eqLhsHead2? target
  let tgtIsLt := target.isAppOf ``LT.lt
  let run (mode : TransparencyMode) : MetaM (Option Expr) := withTransparency mode do
    for decl in lctx do
      if decl.isImplementationDetail then continue
      let dty := decl.type
      if tgtIsLt && !dty.isAppOf ``LT.lt then continue
      if tgtEq?.isSome && dty.isAppOf ``LT.lt then continue
      if let (some th, some lh) := (tgtHead, eqLhsHead2? dty) then
        if th != lh then continue
      let st ← saveState
      if ← isDefEq dty target then
        return some decl.toExpr
      st.restore
    return none
  if let some h ← run .reducible then return some h
  run .default

private def findCode2 (P codeIdx : Expr) : MetaM (Option (Expr × Expr)) := do
  let c ← mkFreshExprMVar codeTy2
  let getE ← mkGetElem2 P codeIdx
  let tgt ← mkEq getE (mkSome2 codeTy2 c)
  if let some hc ← findHyp2 tgt then
    return some (← instantiateMVars c, hc)
  return none

private def decodeInstr2 (c : Expr) (pc : Nat) : MetaM (Option (Name × Nat)) := do
  let instrsE ← whnf (mkApp (Lean.mkConst ``Code.instrs) c)
  let getE ← mkGetElem2 instrsE (mkNatLit pc)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    let ins ← whnf getW.appArg!
    if ins.isAppOfArity ``Instr.mk 3 then
      let opW ← whnf (ins.getArg! 0)
      let some opName := opW.constName? | return none
      let some arg ← evalNat2? (ins.getArg! 1) | return none
      return some (opName, arg)
  return none

private def evalExcHandler2 (c : Expr) (pc : Nat) : MetaM (Option (Expr × Option (Expr × Expr × Expr))) := do
  let exctE ← whnf (mkApp (Lean.mkConst ``Code.exceptiontable) c)
  let callE := mkApp2 (Lean.mkConst ``getExceptionHandler) exctE (mkNatLit pc)
  let resW ← whnf callE
  let tripleTy ← mkAppM ``Prod #[natTy2, ← mkAppM ``Prod #[natTy2, boolTy2]]
  if resW.isAppOfArity ``Option.none 1 then
    let _tgt ← mkEq callE (mkNone2 tripleTy)
    if ← isDefEq callE (mkNone2 tripleTy) then
      return some (← mkEqRefl (mkNone2 tripleTy), none)
    return none
  if resW.isAppOfArity ``Option.some 2 then
    let inner ← whnf resW.appArg!
    if inner.isAppOfArity ``Prod.mk 4 then
      let hE := inner.getArg! 2
      let rest ← whnf (inner.getArg! 3)
      if rest.isAppOfArity ``Prod.mk 4 then
        let lE := rest.getArg! 2
        let bE := rest.getArg! 3
        let expected := mkSome2 tripleTy (← mkAppM ``Prod.mk #[hE, ← mkAppM ``Prod.mk #[lE, bE]])
        if ← isDefEq callE expected then
          return some (← mkEqRefl expected, some (hE, lE, bE))
  return none

private def cleanSt2 (s : Expr) : MetaM Expr := do
  let s ← reduceStruct2 s
  let regs ← reduceStruct2 (.proj ``St 0 s)
  let stk ← reduceStruct2 (.proj ``St 1 s)
  let rt ← reduceStruct2 (.proj ``Regs 0 regs)
  let fr ← reduceStruct2 (.proj ``Regs 1 regs)
  let prev ← reduceStruct2 (.proj ``Regs 2 regs)
  let nextRaw ← reduceStruct2 (.proj ``Regs 3 regs)
  let nextClean ← match ← evalNat2? nextRaw with
    | some k => pure (mkNatLit k)
    | none => pure nextRaw
  let frClean ←
    if fr.isFVar then
      pure fr
    else
      let mut fields : Array Expr := #[]
      for i in [:10] do
        let fi ← reduceStruct2 (.proj ``Frame i fr)
        let fi' ←
          if i == 5 then
            match ← evalNat2? fi with
            | some pc => pure (mkNatLit pc)
            | none => pure fi
          else
            pure fi
        fields := fields.push fi'
      let allFromBase :=
        match fields[0]! with
        | .proj ``Frame 0 base =>
          (List.range 10).all fun i =>
            match fields[i]! with
            | .proj ``Frame j b => i == j && b == base
            | _ => false
        | _ => false
      if allFromBase then
        match fields[0]! with
        | .proj ``Frame 0 base => pure base
        | _ => pure fr
      else
        pure (mkAppN (Lean.mkConst ``Frame.mk) fields)
  let (stkItems, stkTail) ← evalStack2 stk
  let stkClean := mkList2 valTy2 stkItems (some stkTail)
  let regsClean := mkApp4 (Lean.mkConst ``Regs.mk) rt frClean prev nextClean
  let sClean := mkApp2 (Lean.mkConst ``St.mk) regsClean stkClean
  if ← withTransparency .reducible (isDefEq s sClean) then return sClean
  if ← isDefEq s sClean then return sClean else return s

private def commitStep2 (g : MVarId) (rhs hstep : Expr) : TacticM Bool := do
  let eqTy ← inferType hstep
  let some (_, _, newLhs) := eqTy.eq? | return false
  let flatLhs ←
    if newLhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
      let args := newLhs.getAppArgs
      let sClean ← cleanSt2 args[3]!
      pure (mkApp4 (Lean.mkConst ``PyLean.Bytecode.runLoop) args[0]! args[1]! args[2]! sClean)
    else
      pure newLhs
  let gNext ← mkFreshExprSyntheticOpaqueMVar (← mkEq flatLhs rhs)
  g.assign (← mkEqTrans hstep gNext)
  replaceMainGoal [gNext.mvarId!]
  return true

private def commitClose2 (g : MVarId) (rhs hstep : Expr) : TacticM Bool := do
  let eqTy ← inferType hstep
  let some (_, _, newLhs) := eqTy.eq? | return false
  if ← withTransparency .reducible (isDefEq newLhs rhs) then
    g.assign hstep
    replaceMainGoal []
    return true
  if !newLhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
    let gNext ← mkFreshExprSyntheticOpaqueMVar (← mkEq newLhs rhs)
    g.assign (← mkEqTrans hstep gNext)
    let mut curG := gNext.mvarId!
    let hfids ← curG.withContext do
      let lctx ← getLCtx
      let mut acc : List FVarId := []
      for decl in lctx do
        if decl.isImplementationDetail then continue
        if let some (_, eqL, eqR) := decl.type.eq? then
          if eqL.isFVar && eqR.isAppOfArity ``Array.setIfInBounds 4 then
            acc := decl.fvarId :: acc
      pure acc
    for hfid in hfids do
      try
        curG ← Lean.Meta.subst curG hfid
      catch _ =>
        pure ()
    let closed ← curG.withContext do
      let tgt := (← instantiateMVars (← curG.getType)).consumeMData
      if let some (_, l, r) := tgt.eq? then
        if ← withTransparency .reducible (isDefEq l r) then
          curG.assign (← mkEqRefl l)
          return true
        if ← isDefEq l r then
          curG.assign (← mkEqRefl l)
          return true
      return false
    if closed then
      replaceMainGoal []
      return true
    replaceMainGoal [curG]
    return true
  commitStep2 g rhs hstep

private def findFastDef2 (e : Expr) : MetaM (Option (Expr × Expr)) := do
  let eW ← whnfCore e
  let .fvar fid := eW | return none
  let lctx ← getLCtx
  for decl in lctx do
    if decl.isImplementationDetail then continue
    if let some (_, lhs, rhs) := decl.type.eq? then
      if lhs.isFVar && lhs.fvarId! == fid && rhs.isAppOfArity ``Array.setIfInBounds 4 then
        return some (rhs, decl.toExpr)
  return none

private def isTrackedFast2 (fastE : Expr) : MetaM Bool := do
  if fastE.isAppOfArity ``Array.setIfInBounds 4 then return true
  return (← findFastDef2 fastE).isSome

private partial def proveLtArraySize2 (idx : Nat) (arr : Expr) : MetaM (Option Expr) := do
  let arr ← reduceStruct2 arr
  if let some (rhs, hfv) ← findFastDef2 arr then
    if let some hRhs ← proveLtArraySize2 idx rhs then
      let arrValTy := Lean.mkApp (Lean.mkConst ``Array [Level.zero]) valTy2
      let lam ← withLocalDeclD `a arrValTy fun a => do
        mkLambdaFVars #[a] (← mkAppM ``LT.lt #[mkNatLit idx, ← mkAppM ``Array.size #[a]])
      return some (← mkEqMPR (← mkAppM ``congrArg #[lam, hfv]) hRhs)
    return none
  if arr.isAppOfArity ``Array.setIfInBounds 4 then
    let args := arr.getAppArgs
    let inner := args[1]!
    if let some hIn ← proveLtArraySize2 idx inner then
      let eqSz ← mkAppOptM ``Array.size_setIfInBounds #[some valTy2, some inner, some args[2]!, some args[3]!]
      let lam ← withLocalDeclD `n natTy2 fun n => do
        mkLambdaFVars #[n] (← mkAppM ``LT.lt #[mkNatLit idx, n])
      let h ← mkEqMPR (← mkAppM ``congrArg #[lam, eqSz]) hIn
      return some h
    return none
  let szE ← mkAppM ``Array.size #[arr]
  let tgt ← mkAppM ``LT.lt #[mkNatLit idx, szE]
  findHyp2 tgt

private partial def findFastElem2 (fast : Expr) (idx : Nat) : MetaM (Option (Expr × Expr)) := do
  let fast ← reduceStruct2 fast
  if let some (rhs, hfv) ← findFastDef2 fast then
    if let some (v, hRhs) ← findFastElem2 rhs idx then
      let arrValTy := Lean.mkApp (Lean.mkConst ``Array [Level.zero]) valTy2
      let lam ← withLocalDeclD `a arrValTy fun a => do
        mkLambdaFVars #[a] (← mkGetElem2 a (mkNatLit idx))
      let hstep ← mkAppM ``congrArg #[lam, hfv]
      return some (v, ← mkEqTrans hstep hRhs)
    return none
  if fast.isAppOfArity ``Array.setIfInBounds 4 then
    let args := fast.getAppArgs
    let inner := args[1]!
    let iExpr := args[2]!
    let aVal := args[3]!
    if let some iNat ← evalNat2? iExpr then
      if iNat == idx then
        if let some hsz ← proveLtArraySize2 idx inner then
          let hself ← mkAppOptM ``Array.getElem?_setIfInBounds_self #[some valTy2, some inner, some iExpr, some aVal]
          let hselfTy ← inferType hself
          let some (_, _, hselfRhs) := hselfTy.eq? | return none
          let iteArgs := hselfRhs.getAppArgs
          if hselfRhs.isAppOfArity ``ite 5 then
            let cProp := iteArgs[1]!
            let decInst := iteArgs[2]!
            let hlt ← mkExpectedTypeHint hsz cProp
            let hpos ← mkAppOptM ``ite_eq_left #[some cProp, some decInst, some hlt, some iteArgs[0]!, some iteArgs[3]!, some iteArgs[4]!]
            let h1 ← mkEqTrans hself hpos
            let tgt ← mkEq (← mkGetElem2 fast (mkNatLit idx)) (mkSome2 valTy2 aVal)
            let h2 ← mkExpectedTypeHint h1 tgt
            return some (aVal, h2)
        return none
      else
        if let some (v, hIn) ← findFastElem2 inner idx then
          let hne ← mkDecideProof (← mkAppM ``Ne #[iExpr, mkNatLit idx])
          let hstep ← mkAppOptM ``Array.getElem?_setIfInBounds_ne #[some valTy2, some inner, some iExpr, some (mkNatLit idx), some hne, some aVal]
          return some (v, ← mkEqTrans hstep hIn)
        return none
  let vM ← mkFreshExprMVar valTy2
  let tgt ← mkEq (← mkGetElem2 fast (mkNatLit idx)) (mkSome2 valTy2 vM)
  if let some h ← findHyp2 tgt then
    return some (← instantiateMVars vM, h)
  return none

private def proveBeqNullFalse2 (v : Expr) : MetaM (Option Expr) := do
  let lhs ← mkAppM ``BEq.beq #[v, Lean.mkConst ``Val.null]
  let tgt ← mkEq lhs (Lean.mkConst ``Bool.false)
  if let some h ← findHyp2 tgt then return some h
  let vW ← reduceStruct2 v
  match vW.getAppFn.constName? with
  | some ``Val.none | some ``Val.bool | some ``Val.int | some ``Val.tagged
  | some ``Val.float | some ``Val.str | some ``Val.bytes | some ``Val.ref
  | some ``Val.cls | some ``Val.builtin | some ``Val.methDescr =>
    if ← isDefEq lhs (Lean.mkConst ``Bool.false) then
      return some (← mkEqRefl (Lean.mkConst ``Bool.false))
    return none
  | _ => return none

private def proveValNeNull2 (v : Expr) : MetaM (Option Expr) := do
  let eqTy ← mkEq v (Lean.mkConst ``Val.null)
  let negTy := Lean.mkApp (Lean.mkConst ``Not) eqTy
  if let some h ← findHyp2 negTy then return some h
  let vW ← reduceStruct2 v
  match vW.getAppFn.constName? with
  | some ``Val.none | some ``Val.bool | some ``Val.int | some ``Val.tagged
  | some ``Val.float | some ``Val.str | some ``Val.bytes | some ``Val.ref
  | some ``Val.cls | some ``Val.builtin | some ``Val.methDescr =>
    let prf ← withLocalDeclD `h eqTy fun h => do
      let body := mkApp4 (Lean.mkConst ``Val.noConfusion [Level.zero]) (Lean.mkConst ``False) vW (Lean.mkConst ``Val.null) h
      mkLambdaFVars #[h] body
    if ← isDefEq (← inferType prf) negTy then
      return some prf
    return none
  | _ => return none

private partial def resolveFast2 (opArg : Nat) (argLit arr : Expr) : MetaM (Option (Expr × Expr)) := do
  let aW ← whnfCore arr
  if let some (rhs, hfv) ← findFastDef2 aW then
    if let some (v, hRhs) ← resolveFast2 opArg argLit rhs then
      let arrValTy := Lean.mkApp (Lean.mkConst ``Array [Level.zero]) valTy2
      let lam ← withLocalDeclD `a arrValTy fun a => do
        mkLambdaFVars #[a] (← mkGetElem2 a argLit)
      let hstep ← mkAppM ``congrArg #[lam, hfv]
      return some (v, ← mkEqTrans hstep hRhs)
    return none
  if aW.isAppOfArity ``Array.setIfInBounds 4 then
    let argsA := aW.getAppArgs
    let inner := argsA[1]!
    let iExpr := argsA[2]!
    let aVal := argsA[3]!
    if let some iNat ← evalNat2? iExpr then
      if iNat == opArg then
        return none
      else
        if let some (v, hinner) ← resolveFast2 opArg argLit inner then
          let hne ← mkDecideProof (← mkAppM ``Ne #[iExpr, argLit])
          let hstep ← mkAppOptM ``Array.getElem?_setIfInBounds_ne #[some valTy2, some inner, some iExpr, some argLit, some hne, some aVal]
          return some (v, ← mkEqTrans hstep hinner)
        return none
  let vM ← mkFreshExprMVar valTy2
  let tgt ← mkEq (← mkGetElem2 arr argLit) (mkSome2 valTy2 vM)
  if let some h ← findHyp2 tgt then
    return some (← instantiateMVars vM, h)
  return none

private partial def resolvePendingNull2 (rtE : Expr) (visited : List FVarId := []) : MetaM (Option Expr) := do
  let pendE ← reduceStruct2 (.proj ``Rt 8 rtE)
  let pendTgt ← mkEq pendE (Lean.mkConst ``Val.null)
  if let some h ← findHyp2 pendTgt then
    return some h
  let rtW ← whnfCore rtE
  if let .fvar fid := rtW then
    if visited.contains fid then return none
    let lctx ← getLCtx
    for decl in lctx do
      if decl.isImplementationDetail then continue
      if let some (_, lhs, rhs) := decl.type.eq? then
        if rhs.isFVar && rhs.fvarId! == fid then
          let lhsPend ← reduceStruct2 (.proj ``Rt 8 lhs)
          let prevRt? : Option Expr :=
            match lhsPend with
            | .proj ``Rt 8 p => some p
            | _ => if lhsPend.isAppOfArity ``Rt.pendingExc 1 then some lhsPend.appArg! else none
          if let some prevRt := prevRt? then
            if let some hpPrev ← resolvePendingNull2 prevRt (fid :: visited) then
              let hSym ← mkEqSymm decl.toExpr
              let hCong ← mkCongrArg (Lean.mkConst ``Rt.pendingExc) hSym
              return some (← mkEqTrans hCong hpPrev)
  return none

private def evalName2 (c : Expr) (idx : Nat) : MetaM (Option (Expr × Expr)) := do
  let namesE ← whnf (mkApp (Lean.mkConst ``Code.names) c)
  let getE ← mkGetElem2 namesE (mkNatLit idx)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    let nmE ← whnf getW.appArg!
    if let .lit (.strVal s) := nmE then
      let sLit := mkStrLit s
      if ← isDefEq getE (mkSome2 strTy2 sLit) then
        return some (sLit, ← mkEqRefl (mkSome2 strTy2 sLit))
  return none

private def stepRunLoopExt2 (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let args := lhs.getAppArgs
  let P := args[0]!
  let om := args[1]!
  let fuel := args[2]!
  let s := args[3]!
  let regs ← reduceStruct2 (.proj ``St 0 s)
  let stk ← reduceStruct2 (.proj ``St 1 s)
  let rt ← reduceStruct2 (.proj ``Regs 0 regs)
  let fr ← reduceStruct2 (.proj ``Regs 1 regs)
  let prevE ← reduceStruct2 (.proj ``Regs 2 regs)
  let nextE ← reduceStruct2 (.proj ``Regs 3 regs)
  let codeIdx ← reduceStruct2 (.proj ``Frame 0 fr)
  let funcObj ← reduceStruct2 (.proj ``Frame 1 fr)
  let glob ← reduceStruct2 (.proj ``Frame 2 fr)
  let builtins ← reduceStruct2 (.proj ``Frame 3 fr)
  let ownerE ← reduceStruct2 (.proj ``Frame 9 fr)
  let some pc ← evalNat2? nextE | return false
  let some (c, hc) ← findCode2 P codeIdx | return false
  let some (opName, opArg) ← decodeInstr2 c pc | return false
  let argLit := mkNatLit opArg
  let (stkItems, stkTail) ← evalStack2 stk
  let flatStack := mkList2 valTy2 stkItems (some stkTail)
  let mkHi := do
    let expectedIns := mkSome2 (Lean.mkConst ``Instr) (mkInstr2 opName argLit)
    let getIns ← mkGetElem2 (mkApp (Lean.mkConst ``Code.instrs) c) (mkNatLit pc)
    if !(← isDefEq getIns expectedIns) then return none
    return some (← mkEqRefl expectedIns)
  let topPrev := mkCons2 (Lean.mkConst ``Frame) (Lean.mkConst ``entryFrame) (mkNil2 (Lean.mkConst ``Frame))
  let resolveOwnerThread : MetaM (Option Expr) := do
    let thr := Lean.mkConst ``FrameOwner.thread
    if ← isDefEq ownerE thr then return some (← mkEqRefl thr)
    findHyp2 (← mkEq ownerE thr)

  match opName with
  | ``Op.RAISE_VARARGS =>
    if opArg != 0 && opArg != 2 then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some hi ← mkHi | return false
    let some (hh, handlerOpt) ← evalExcHandler2 c pc | return false
    let evM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    if opArg == 0 then
      let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
        let callE := mkAppN (Lean.mkConst ``doRaise) #[om, ctx, Lean.mkConst ``Val.null, Lean.mkConst ``Val.null, rt]
        mkForallFVars #[ctx] (← mkEq callE (mkEErr2 rtTy2 (Lean.mkConst ``Unit) (mkExcErr2 evM) rtM))
      let some hraise ← findHyp2 tgt | return false
      match handlerOpt with
      | some (hE, lE, bE) =>
        commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_RAISE_VARARGS_0_caught)
          #[P, om, n', s, c, ← instantiateMVars evM, ← instantiateMVars rtM, hE, lE, bE, hc, hi, hh, hraise])
      | none =>
        if !(← isDefEq prevE topPrev) then return false
        let hprev ← mkEqRefl topPrev
        let some hown ← resolveOwnerThread | return false
        commitClose2 g rhs (mkAppN (Lean.mkConst ``runLoop_RAISE_VARARGS_0_uncaught_top)
          #[P, om, n', s, c, ← instantiateMVars evM, ← instantiateMVars rtM, hc, hi, hprev, hown, hh, hraise])
    else
      let cause :: exc :: restItems := stkItems | return false
      let rest := mkList2 valTy2 restItems (some stkTail)
      let expectedStk := mkCons2 valTy2 cause (mkCons2 valTy2 exc rest)
      if !(← isDefEq flatStack expectedStk) then return false
      let hst ← mkEqRefl expectedStk
      let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
        let callE := mkAppN (Lean.mkConst ``doRaise) #[om, ctx, exc, cause, rt]
        mkForallFVars #[ctx] (← mkEq callE (mkEErr2 rtTy2 (Lean.mkConst ``Unit) (mkExcErr2 evM) rtM))
      let some hraise ← findHyp2 tgt | return false
      match handlerOpt with
      | some (hE, lE, bE) =>
        commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_RAISE_VARARGS_2_caught)
          #[P, om, n', s, c, cause, exc, ← instantiateMVars evM, rest, ← instantiateMVars rtM, hE, lE, bE, hc, hi, hst, hh, hraise])
      | none =>
        if !(← isDefEq prevE topPrev) then return false
        let hprev ← mkEqRefl topPrev
        let some hown ← resolveOwnerThread | return false
        commitClose2 g rhs (mkAppN (Lean.mkConst ``runLoop_RAISE_VARARGS_2_uncaught_top)
          #[P, om, n', s, c, cause, exc, ← instantiateMVars evM, rest, ← instantiateMVars rtM, hc, hi, hst, hprev, hown, hh, hraise])

  | ``Op.BINARY_SLICE =>
    let some n' ← splitFuel2 fuel 1 | return false
    let stopV :: startV :: cont :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 stopV (mkCons2 valTy2 startV (mkCons2 valTy2 cont rest))
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let heapE := mkApp (Lean.mkConst ``Rt.heap) rt
    let slRef := Lean.mkApp (Lean.mkConst ``Val.ref) (← mkAppM ``Array.size #[heapE])
    let slObj := mkApp3 (Lean.mkConst ``Obj.slice) startV stopV (Lean.mkConst ``Val.none)
    let rtAlloc ← mkAppM ``Rt.mk #[
      ← mkAppM ``Array.push #[heapE, slObj],
      mkApp (Lean.mkConst ``Rt.out) rt, mkApp (Lean.mkConst ``Rt.excInfo) rt,
      mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt, mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
      mkApp (Lean.mkConst ``Rt.nextVersion) rt, mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
      mkApp (Lean.mkConst ``Rt.stackSpace) rt, mkApp (Lean.mkConst ``Rt.pendingExc) rt,
      mkApp (Lean.mkConst ``Rt.sameImmediate) rt, mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
      mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt, mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
      mkApp (Lean.mkConst ``Rt.cRecursionReached) rt, mkApp (Lean.mkConst ``Rt.profile) rt]
    let resM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let tgtOk ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.getItem) #[om, ctx, cont, slRef, rtAlloc]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 valTy2 resM rtM))
    if let some hget ← findHyp2 tgtOk then
      return ← commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_BINARY_SLICE_ok_v2)
        #[P, om, n', s, c, argLit, cont, startV, stopV, ← instantiateMVars resM, rest, ← instantiateMVars rtM, hc, hi, hst, hget])
    let evM ← mkFreshExprMVar valTy2
    let rtErrM ← mkFreshExprMVar rtTy2
    let tgtErr ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.getItem) #[om, ctx, cont, slRef, rtAlloc]
      mkForallFVars #[ctx] (← mkEq callE (mkEErr2 rtTy2 valTy2 (mkExcErr2 evM) rtErrM))
    let some hgetE ← findHyp2 tgtErr | return false
    let some (hh, handlerOpt) ← evalExcHandler2 c pc | return false
    match handlerOpt with
    | some (hE, lE, bE) =>
      commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_BINARY_SLICE_err_v2_caught)
        #[P, om, n', s, c, argLit, cont, startV, stopV, ← instantiateMVars evM, rest, ← instantiateMVars rtErrM, hE, lE, bE, hc, hi, hst, hh, hgetE])
    | none =>
      if !(← isDefEq prevE topPrev) then return false
      let hprev ← mkEqRefl topPrev
      let some hown ← resolveOwnerThread | return false
      commitClose2 g rhs (mkAppN (Lean.mkConst ``runLoop_BINARY_SLICE_err_v2_uncaught_top)
        #[P, om, n', s, c, argLit, cont, startV, stopV, ← instantiateMVars evM, rest, ← instantiateMVars rtErrM, hc, hi, hst, hprev, hown, hh, hgetE])

  | ``Op.STORE_SLICE =>
    let some n' ← splitFuel2 fuel 1 | return false
    let stopV :: startV :: cont :: val :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 stopV (mkCons2 valTy2 startV (mkCons2 valTy2 cont (mkCons2 valTy2 val rest)))
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let heapE := mkApp (Lean.mkConst ``Rt.heap) rt
    let slRef := Lean.mkApp (Lean.mkConst ``Val.ref) (← mkAppM ``Array.size #[heapE])
    let slObj := mkApp3 (Lean.mkConst ``Obj.slice) startV stopV (Lean.mkConst ``Val.none)
    let rtAlloc ← mkAppM ``Rt.mk #[
      ← mkAppM ``Array.push #[heapE, slObj],
      mkApp (Lean.mkConst ``Rt.out) rt, mkApp (Lean.mkConst ``Rt.excInfo) rt,
      mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt, mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
      mkApp (Lean.mkConst ``Rt.nextVersion) rt, mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
      mkApp (Lean.mkConst ``Rt.stackSpace) rt, mkApp (Lean.mkConst ``Rt.pendingExc) rt,
      mkApp (Lean.mkConst ``Rt.sameImmediate) rt, mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
      mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt, mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
      mkApp (Lean.mkConst ``Rt.cRecursionReached) rt, mkApp (Lean.mkConst ``Rt.profile) rt]
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.setItem) #[om, ctx, cont, slRef, val, rtAlloc]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hset ← findHyp2 tgt | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_STORE_SLICE_ok)
      #[P, om, n', s, c, argLit, val, cont, startV, stopV, rest, ← instantiateMVars rtM, hc, hi, hst, hset])

  | ``Op.CALL_INTRINSIC_2 =>
    let some n' ← splitFuel2 fuel 1 | return false
    let v1 :: v2 :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 v1 (mkCons2 valTy2 v2 rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let resM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx =>
      withLocalDeclD `frVar (Lean.mkConst ``Frame) fun frVar => do
        let callE := mkAppN (Lean.mkConst ``ObjModel.intrinsic2) #[om, ctx, frVar, argLit, v2, v1, rt]
        mkForallFVars #[ctx, frVar] (← mkEq callE (mkEOk2 rtTy2 valTy2 resM rtM))
    let some hcall ← findHyp2 tgt | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_CALL_INTRINSIC_2_ok)
      #[P, om, n', s, c, argLit, v1, v2, ← instantiateMVars resM, rest, ← instantiateMVars rtM, hc, hi, hst, hcall])

  | ``Op.LOAD_BUILD_CLASS =>
    let some n' ← splitFuel2 fuel 1 | return false
    let some hi ← mkHi | return false
    let bM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let optValTy := Lean.mkApp (Lean.mkConst ``Option [Level.zero]) valTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``optItemOf) #[om, ctx, builtins, mkStrLit "__build_class__", rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 optValTy (mkSome2 valTy2 bM) rtM))
    let some hbc ← findHyp2 tgt | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_BUILD_CLASS_ok)
      #[P, om, n', s, c, argLit, ← instantiateMVars bM, ← instantiateMVars rtM, hc, hi, hbc])

  | ``Op.RETURN_GENERATOR =>
    let some n' ← splitFuel2 fuel 2 | return false
    let some hi ← mkHi | return false
    if !(← isDefEq prevE topPrev) then return false
    let hprev ← mkEqRefl topPrev
    let some (tc, htr) ← findCode2 P (mkNatLit 0) | return false
    let expectedExit := mkSome2 (Lean.mkConst ``Instr) (mkInstr2 ``Op.INTERPRETER_EXIT (mkNatLit 0))
    let getExit ← mkGetElem2 (mkApp (Lean.mkConst ``Code.instrs) tc) (mkNatLit 1)
    if !(← isDefEq getExit expectedExit) then return false
    let htri ← mkEqRefl expectedExit
    let funcM ← mkFreshExprMVar funcObjTy2
    let tgt ← mkEq (mkApp2 (Lean.mkConst ``getFunc) funcObj rt) (mkEOk2 rtTy2 funcObjTy2 funcM rt)
    let some hfunc ← findHyp2 tgt | return false
    commitClose2 g rhs (mkAppN (Lean.mkConst ``runLoop_RETURN_GENERATOR_ok)
      #[P, om, n', s, c, tc, argLit, ← instantiateMVars funcM, htr, htri, hc, hi, hprev, hfunc])

  | ``Op.CONTAINS_OP =>
    let some n' ← splitFuel2 fuel 1 | return false
    let r :: l :: restItems := stkItems | return false
    let rW ← whnf r
    let lW ← whnf l
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 rW (mkCons2 valTy2 lW rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let evM ← mkFreshExprMVar valTy2
    let rtErrM ← mkFreshExprMVar rtTy2
    let tgtErr ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.contains) #[om, ctx, rW, lW, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEErr2 rtTy2 boolTy2 (mkExcErr2 evM) rtErrM))
    let some hcont ← findHyp2 tgtErr | return false
    let some (hh, handlerOpt) ← evalExcHandler2 c (pc + 1) | return false
    match handlerOpt with
    | some (hE, lE, bE) =>
      commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_CONTAINS_OP_err_caught)
        #[P, om, n', s, c, argLit, lW, rW, ← instantiateMVars evM, rest, ← instantiateMVars rtErrM, hE, lE, bE, hc, hi, hst, hh, hcont])
    | none =>
      if !(← isDefEq prevE topPrev) then return false
      let hprev ← mkEqRefl topPrev
      let some hown ← resolveOwnerThread | return false
      commitClose2 g rhs (mkAppN (Lean.mkConst ``runLoop_CONTAINS_OP_err_uncaught_top)
        #[P, om, n', s, c, argLit, lW, rW, ← instantiateMVars evM, rest, ← instantiateMVars rtErrM, hc, hi, hst, hprev, hown, hh, hcont])

  | ``Op.COPY_FREE_VARS =>
    if opArg != 1 then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some hi ← mkHi | return false
    let nlocE := mkApp (Lean.mkConst ``Code.nlocalsplus) c
    let nlocW ← whnf nlocE
    let some nloc := nlocW.rawNatLit? | return false
    let slotLit := mkNatLit (nloc - 1)
    let lhsSlot ← mkAppM ``HSub.hSub #[nlocE, mkNatLit 1]
    if !(← isDefEq lhsSlot slotLit) then return false
    let hslot ← mkEqRefl slotLit
    let fnM ← mkFreshExprMVar funcObjTy2
    let c0M ← mkFreshExprMVar valTy2
    let tgtFn ← mkEq (mkApp2 (Lean.mkConst ``getFunc) funcObj rt) (mkEOk2 rtTy2 funcObjTy2 fnM rt)
    let some hfn ← findHyp2 tgtFn | return false
    let fnV ← instantiateMVars fnM
    let arrValTy := Lean.mkApp (Lean.mkConst ``Array [Level.zero]) valTy2
    let clArr := mkAppN (Lean.mkConst ``Array.mk [Level.zero]) #[valTy2, mkList2 valTy2 [c0M]]
    let tgtCl ← mkEq (mkApp2 (Lean.mkConst ``tupleItems) (mkApp (Lean.mkConst ``FuncObj.closure) fnV) rt)
      (mkEOk2 rtTy2 arrValTy clArr rt)
    let some hcl ← findHyp2 tgtCl | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_COPY_FREE_VARS_1_lit)
      #[P, om, n', s, c, fnV, ← instantiateMVars c0M, slotLit, hc, hi, hslot, hfn, hcl])

  | ``Op.MAKE_CELL =>
    let some n' ← splitFuel2 fuel 1 | return false
    let some hi ← mkHi | return false
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    let some (v, hloc) ← resolveFast2 opArg argLit fastE | return false
    let heapE := mkApp (Lean.mkConst ``Rt.heap) rt
    let rtPush ← mkAppM ``Rt.mk #[
      ← mkAppM ``Array.push #[heapE, Lean.mkApp (Lean.mkConst ``Obj.cell) v],
      mkApp (Lean.mkConst ``Rt.out) rt, mkApp (Lean.mkConst ``Rt.excInfo) rt,
      mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt, mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
      mkApp (Lean.mkConst ``Rt.nextVersion) rt, mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
      mkApp (Lean.mkConst ``Rt.stackSpace) rt, mkApp (Lean.mkConst ``Rt.pendingExc) rt,
      mkApp (Lean.mkConst ``Rt.sameImmediate) rt, mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
      mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt, mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
      mkApp (Lean.mkConst ``Rt.cRecursionReached) rt, mkApp (Lean.mkConst ``Rt.profile) rt]
    let rtM ← mkFreshExprMVar rtTy2
    let some hrt ← findHyp2 (← mkEq rtPush rtM) | return false
    let fc ← reduceStruct2 (.proj ``Frame 0 fr)
    let ffo ← reduceStruct2 (.proj ``Frame 1 fr)
    let fgl ← reduceStruct2 (.proj ``Frame 2 fr)
    let fbu ← reduceStruct2 (.proj ``Frame 3 fr)
    let flo ← reduceStruct2 (.proj ``Frame 4 fr)
    let fip ← reduceStruct2 (.proj ``Frame 5 fr)
    let fro ← reduceStruct2 (.proj ``Frame 6 fr)
    let fstk ← reduceStruct2 (.proj ``Frame 8 fr)
    let fown ← reduceStruct2 (.proj ``Frame 9 fr)
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_MAKE_CELL_eq)
      #[P, om, n', rt, fc, ffo, fgl, fbu, flo, fip, fro, fastE, fstk, fown, prevE, mkNatLit pc, mkNatLit (pc + 1), flatStack, c, argLit, v, ← instantiateMVars rtM, hc, hi, ← mkEqRefl (mkNatLit (pc + 1)), hloc, hrt])

  | ``Op.MATCH_MAPPING =>
    let some n' ← splitFuel2 fuel 1 | return false
    let subj :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 subj rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let bM ← mkFreshExprMVar boolTy2
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← mkEq (mkApp3 (Lean.mkConst ``ObjModel.isMapping) om subj rt) (mkEOk2 rtTy2 boolTy2 bM rtM)
    let some hmap ← findHyp2 tgt | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_MATCH_MAPPING_ok)
      #[P, om, n', s, c, argLit, subj, ← instantiateMVars bM, rest, ← instantiateMVars rtM, hc, hi, hst, hmap])

  | ``Op.BUILD_SET =>
    let some n' ← splitFuel2 fuel 1 | return false
    if stkItems.length < opArg then return false
    let vsRev := stkItems.take opArg
    let vs := vsRev.reverse
    let restItems := stkItems.drop opArg
    let rest := mkList2 valTy2 restItems (some stkTail)
    let vsList := mkList2 valTy2 vs
    let revVs ← mkAppM ``List.reverse #[vsList]
    let expectedStk ← mkAppM ``List.append #[revVs, rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let heapE := mkApp (Lean.mkConst ``Rt.heap) rt
    let sref := Lean.mkApp (Lean.mkConst ``Val.ref) (← mkAppM ``Array.size #[heapE])
    let pairTy ← mkAppM ``Prod #[Lean.mkConst ``Int, valTy2]
    let emptyArr := mkApp2 (Lean.mkConst ``Array.mk [Level.zero]) pairTy (mkNil2 pairTy)
    let setObj := mkApp2 (Lean.mkConst ``Obj.set) (Lean.mkConst ``Bool.false) emptyArr
    let rtSet ← mkAppM ``Rt.mk #[
      ← mkAppM ``Array.push #[heapE, setObj],
      mkApp (Lean.mkConst ``Rt.out) rt, mkApp (Lean.mkConst ``Rt.excInfo) rt,
      mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt, mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
      mkApp (Lean.mkConst ``Rt.nextVersion) rt, mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
      mkApp (Lean.mkConst ``Rt.stackSpace) rt, mkApp (Lean.mkConst ``Rt.pendingExc) rt,
      mkApp (Lean.mkConst ``Rt.sameImmediate) rt, mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
      mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt, mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
      mkApp (Lean.mkConst ``Rt.cRecursionReached) rt, mkApp (Lean.mkConst ``Rt.profile) rt]
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `e (Lean.mkConst ``Env) fun e => do
      let callE := mkAppN (Lean.mkConst ``setAddAll) #[e, sref, vsList, rtSet]
      mkForallFVars #[e] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hadd ← findHyp2 tgt | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_BUILD_SET_ok_v2)
      #[P, om, n', s, c, argLit, vsList, rest, ← instantiateMVars rtM, hc, hi, hst, hlen, hadd])

  | ``Op.CALL_FUNCTION_EX =>
    let some n' ← splitFuel2 fuel 1 | return false
    let kwargs :: callargs :: selfOrNull :: func :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 kwargs (mkCons2 valTy2 callargs (mkCons2 valTy2 selfOrNull (mkCons2 valTy2 func rest)))
    if !(← isDefEq flatStack expectedStk) then return false
    let evM ← mkFreshExprMVar valTy2
    let rtErrM ← mkFreshExprMVar rtTy2
    let tgtErr ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.callDict) #[om, ctx, func, callargs, kwargs, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEErr2 rtTy2 valTy2 (mkExcErr2 evM) rtErrM))
    let some hcall ← findHyp2 tgtErr | return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let tupTgt ← mkEq (mkApp2 (Lean.mkConst ``isExactTuple) callargs rt)
      (mkEOk2 rtTy2 boolTy2 (Lean.mkConst ``Bool.true) rt)
    let some htup ← findHyp2 tupTgt | return false
    let fnTgt ← mkEq (mkApp2 (Lean.mkConst ``isFunction) func rt)
      (mkEOk2 rtTy2 boolTy2 (Lean.mkConst ``Bool.false) rt)
    let some hnotFn ← findHyp2 fnTgt | return false
    let some (hh, handlerOpt) ← evalExcHandler2 c (pc + 1) | return false
    match handlerOpt with
    | some (hE, lE, bE) =>
      commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_CALL_FUNCTION_EX_err_caught)
        #[P, om, n', s, c, argLit, func, selfOrNull, callargs, kwargs, ← instantiateMVars evM, rest, ← instantiateMVars rtErrM, hE, lE, bE, hc, hi, hst, hh, htup, hnotFn, hcall])
    | none =>
      if !(← isDefEq prevE topPrev) then return false
      let hprev ← mkEqRefl topPrev
      let some hown ← resolveOwnerThread | return false
      commitClose2 g rhs (mkAppN (Lean.mkConst ``runLoop_CALL_FUNCTION_EX_err_uncaught_top)
        #[P, om, n', s, c, argLit, func, selfOrNull, callargs, kwargs, ← instantiateMVars evM, rest, ← instantiateMVars rtErrM, hc, hi, hst, hprev, hown, hh, htup, hnotFn, hcall])

  | ``Op.RESUME =>
    if !rt.isFVar then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some hi ← mkHi | return false
    let some hp ← resolvePendingNull2 rt | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_RESUME) #[P, om, n', s, c, argLit, hc, hi, hp])

  | ``Op.BUILD_TUPLE =>
    if opArg == 0 || stkItems.length < opArg then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let vs := (stkItems.take opArg).reverse
    let v0 :: vsTl := vs | return false
    let rest := mkList2 valTy2 (stkItems.drop opArg) (some stkTail)
    let vsList := mkList2 valTy2 vs
    let revVs ← mkAppM ``List.reverse #[vsList]
    let expectedStk ← mkAppM ``List.append #[revVs, rest]
    if !(← isDefEq flatStack expectedStk) then return false
    let heapE := mkApp (Lean.mkConst ``Rt.heap) rt
    let vsToArr ← mkAppM ``List.toArray #[vsList]
    let tupObj := Lean.mkApp (Lean.mkConst ``Obj.tuple) vsToArr
    let rtPush ← mkAppM ``Rt.mk #[
      ← mkAppM ``Array.push #[heapE, tupObj],
      mkApp (Lean.mkConst ``Rt.out) rt, mkApp (Lean.mkConst ``Rt.excInfo) rt,
      mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt, mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
      mkApp (Lean.mkConst ``Rt.nextVersion) rt, mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
      mkApp (Lean.mkConst ``Rt.stackSpace) rt, mkApp (Lean.mkConst ``Rt.pendingExc) rt,
      mkApp (Lean.mkConst ``Rt.sameImmediate) rt, mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
      mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt, mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
      mkApp (Lean.mkConst ``Rt.cRecursionReached) rt, mkApp (Lean.mkConst ``Rt.profile) rt]
    let rtM ← mkFreshExprMVar rtTy2
    let some hrt ← findHyp2 (← mkEq rtPush rtM) | return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    let hne := mkApp3 (Lean.mkConst ``List.cons_ne_nil [Level.zero]) valTy2 v0 (mkList2 valTy2 vsTl)
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_BUILD_TUPLE_ne_eq)
      #[P, om, n', s, c, argLit, vsList, rest, ← instantiateMVars rtM, hc, hi, hst, hlen, hne, hrt])

  | ``Op.LOAD_FAST =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (v, hv) ← findFastElem2 fastE opArg | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST)
      #[P, om, n', s, c, argLit, v, hc, hi, hv])

  | ``Op.LOAD_FAST_BORROW =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (v, hv) ← findFastElem2 fastE opArg | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_BORROW)
      #[P, om, n', s, c, argLit, v, hc, hi, hv])

  | ``Op.LOAD_FAST_LOAD_FAST =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (a, ha) ← findFastElem2 fastE (opArg >>> 4) | return false
    let some (b, hb) ← findFastElem2 fastE (opArg &&& 15) | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_LOAD_FAST)
      #[P, om, n', s, c, argLit, a, b, hc, hi, ha, hb])

  | ``Op.LOAD_FAST_BORROW_LOAD_FAST_BORROW =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (a, ha) ← findFastElem2 fastE (opArg >>> 4) | return false
    let some (b, hb) ← findFastElem2 fastE (opArg &&& 15) | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW)
      #[P, om, n', s, c, argLit, a, b, hc, hi, ha, hb])

  | ``Op.LOAD_FAST_CHECK =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (v, hv) ← findFastElem2 fastE opArg | return false
    let some hnn ← proveBeqNullFalse2 v | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_CHECK)
      #[P, om, n', s, c, argLit, v, hc, hi, hv, hnn])

  | ``Op.LOAD_FAST_AND_CLEAR =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (v, hv) ← findFastElem2 fastE opArg | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_FAST_AND_CLEAR)
      #[P, om, n', s, c, argLit, v, hc, hi, hv])

  | ``Op.STORE_FAST_LOAD_FAST =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    let some n' ← splitFuel2 fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let newFast := mkApp4 (Lean.mkConst ``Array.setIfInBounds [Level.zero]) valTy2 fastE (mkNatLit (opArg >>> 4)) v
    let some (w, hw) ← findFastElem2 newFast (opArg &&& 15) | return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_STORE_FAST_LOAD_FAST)
      #[P, om, n', s, c, argLit, v, w, rest, hc, hi, hst, hw])

  | ``Op.DELETE_FAST =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (v, hv) ← findFastElem2 fastE opArg | return false
    let some hnn ← proveBeqNullFalse2 v | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_DELETE_FAST)
      #[P, om, n', s, c, argLit, v, hc, hi, hv, hnn])

  | ``Op.LOAD_DEREF =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let some (cell, hloc) ← findFastElem2 fastE opArg | return false
    let vM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let cellTgt ← mkEq (mkApp2 (Lean.mkConst ``cellGet) cell rt) (mkEOk2 rtTy2 valTy2 vM rtM)
    let some hcell ← findHyp2 cellTgt | return false
    let v ← instantiateMVars vM
    let rt' ← reduceStruct2 (← instantiateMVars rtM)
    let some hnn ← proveValNeNull2 v | return false
    let some hi ← mkHi | return false
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_DEREF_ok)
      #[P, om, n', s, c, argLit, cell, v, rt', hc, hi, hloc, hcell, hnn])

  | ``Op.STORE_DEREF =>
    let fastE ← reduceStruct2 (.proj ``Frame 7 fr)
    if !(← isTrackedFast2 fastE) then return false
    let some n' ← splitFuel2 fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some (cell, hloc) ← findFastElem2 fastE opArg | return false
    let rtM ← mkFreshExprMVar rtTy2
    let cellTgt ← mkEq (mkApp3 (Lean.mkConst ``cellSet) cell v rt)
      (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some hcell ← findHyp2 cellTgt | return false
    let some hi ← mkHi | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_STORE_DEREF_ok)
      #[P, om, n', s, c, argLit, v, cell, rest, ← reduceStruct2 (← instantiateMVars rtM), hc, hi, hst, hloc, hcell])

  | ``Op.CALL_INTRINSIC_1 =>
    let some n' ← splitFuel2 fuel 1 | return false
    let v :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let resM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx =>
      withLocalDeclD `frVar (Lean.mkConst ``Frame) fun frVar => do
        let callE := mkAppN (Lean.mkConst ``ObjModel.intrinsic1) #[om, ctx, frVar, argLit, v, rt]
        mkForallFVars #[ctx, frVar] (← mkEq callE (mkEOk2 rtTy2 valTy2 resM rtM))
    let some hcall ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_CALL_INTRINSIC_1_ok)
      #[P, om, n', s, c, argLit, v, ← instantiateMVars resM, rest, ← instantiateMVars rtM, hc, hi, hst, hcall])

  | ``Op.DELETE_ATTR =>
    let some n' ← splitFuel2 fuel 1 | return false
    let owner :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 owner rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some (nmLit, hname) ← evalName2 c opArg | return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.delAttr) #[om, ctx, owner, nmLit, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hdel ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_DELETE_ATTR_ok)
      #[P, om, n', s, c, argLit, nmLit, owner, rest, ← instantiateMVars rtM, hc, hi, hst, hname, hdel])

  | ``Op.MAKE_FUNCTION =>
    let some n' ← splitFuel2 fuel 1 | return false
    let codeVal :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 codeVal rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let fnM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let bodyE := mkAppN (Lean.mkConst ``makeFuncBody) #[P, glob, builtins, codeVal, rt]
    let tgt ← mkEq bodyE (mkEOk2 rtTy2 valTy2 fnM rtM)
    let some hmk ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_MAKE_FUNCTION_ok_ext)
      #[P, om, n', s, c, argLit, codeVal, ← instantiateMVars fnM, rest, ← instantiateMVars rtM, hc, hi, hst, hmk])

  | ``Op.SET_FUNCTION_ATTRIBUTE =>
    let some n' ← splitFuel2 fuel 1 | return false
    let fnVal :: attr :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 fnVal (mkCons2 valTy2 attr rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let bodyE := mkAppN (Lean.mkConst ``setFuncAttrBody) #[argLit, attr, fnVal, rt]
    let tgt ← mkEq bodyE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some hset ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_SET_FUNCTION_ATTRIBUTE_ok)
      #[P, om, n', s, c, argLit, fnVal, attr, rest, ← instantiateMVars rtM, hc, hi, hst, hset])

  | ``Op.WITH_EXCEPT_START =>
    let some n' ← splitFuel2 fuel 1 | return false
    let val :: x4 :: x3 :: exitSelf :: exitFunc :: restItems := stkItems | return false
    let rest := mkList2 valTy2 restItems (some stkTail)
    let expectedStk := mkCons2 valTy2 val (mkCons2 valTy2 x4 (mkCons2 valTy2 x3
      (mkCons2 valTy2 exitSelf (mkCons2 valTy2 exitFunc rest))))
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let resM ← mkFreshExprMVar valTy2
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``withExceptStartBody) #[om, ctx, exitFunc, exitSelf, val, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 valTy2 resM rtM))
    let some hcall ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_WITH_EXCEPT_START_ok)
      #[P, om, n', s, c, argLit, val, x4, x3, exitSelf, exitFunc,
        ← instantiateMVars resM, rest, ← instantiateMVars rtM, hc, hi, hst, hcall])

  | ``Op.LIST_APPEND =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let v := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let lst := stkItems[opArg]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 v (mkAppend2 valTy2 midE (mkCons2 valTy2 lst (mkNil2 valTy2)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let callE := mkApp3 (Lean.mkConst ``listAppend) lst v rt
    let tgt ← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some happ ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LIST_APPEND_ok)
      #[P, om, n', s, c, argLit, v, lst, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, happ])

  | ``Op.LIST_EXTEND =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let it := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let lst := stkItems[opArg]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 it (mkAppend2 valTy2 midE (mkCons2 valTy2 lst (mkNil2 valTy2)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.listExtend) #[om, ctx, lst, it, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hext ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_LIST_EXTEND_ok)
      #[P, om, n', s, c, argLit, it, lst, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hext])

  | ``Op.DICT_UPDATE =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let upd := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let d := stkItems[opArg]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 upd (mkAppend2 valTy2 midE (mkCons2 valTy2 d (mkNil2 valTy2)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.dictUpdate) #[om, ctx, d, upd, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hupd ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_DICT_UPDATE_ok)
      #[P, om, n', s, c, argLit, upd, d, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hupd])

  | ``Op.SET_UPDATE =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let it := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let s0 := stkItems[opArg]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 it (mkAppend2 valTy2 midE (mkCons2 valTy2 s0 (mkNil2 valTy2)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.setUpdate) #[om, ctx, s0, it, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hupd ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_SET_UPDATE_ok)
      #[P, om, n', s, c, argLit, it, s0, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hupd])

  | ``Op.SET_ADD =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let v := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let s0 := stkItems[opArg]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 v (mkAppend2 valTy2 midE (mkCons2 valTy2 s0 (mkNil2 valTy2)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let exTgt ← mkEq (mkApp2 (Lean.mkConst ``isExactSet) s0 rt) (mkEOk2 rtTy2 boolTy2 (Lean.mkConst ``Bool.true) rt)
    let some hex ← findHyp2 exTgt | return false
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``setAdd) #[om, ctx, s0, v, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hadd ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_SET_ADD_ok)
      #[P, om, n', s, c, argLit, v, s0, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hex, hadd])

  | ``Op.DICT_MERGE =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 4 then return false
    let upd := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let d := stkItems[opArg]!
    let x2 := stkItems[opArg + 1]!
    let x1 := stkItems[opArg + 2]!
    let callable := stkItems[opArg + 3]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 4)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let tail4 := mkList2 valTy2 [d, x2, x1, callable]
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 upd (mkAppend2 valTy2 midE tail4)) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let optNoneVal := mkNone2 valTy2
    let optValTy := Lean.mkApp (Lean.mkConst ``Option [Level.zero]) valTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.dictMerge) #[om, ctx, d, upd, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 optValTy optNoneVal rtM))
    let some hmerge ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_DICT_MERGE_ok)
      #[P, om, n', s, c, argLit, upd, d, x1, x2, callable, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hmerge])

  | ``Op.MAP_ADD =>
    let some n' ← splitFuel2 fuel 1 | return false
    if opArg < 1 || stkItems.length < opArg + 2 then return false
    let v := stkItems[0]!
    let key := stkItems[1]!
    let mid := (stkItems.drop 2).take (opArg - 1)
    let d := stkItems[opArg + 1]!
    let below := mkList2 valTy2 (stkItems.drop (opArg + 2)) (some stkTail)
    let midE := mkList2 valTy2 mid
    let expectedStk := mkAppend2 valTy2 (mkCons2 valTy2 v (mkCons2 valTy2 key (mkAppend2 valTy2 midE (mkCons2 valTy2 d (mkNil2 valTy2))))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTy2
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``dictSet) #[om, ctx, d, key, v, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOk2 rtTy2 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hset ← findHyp2 tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStep2 g rhs (mkAppN (Lean.mkConst ``runLoop_MAP_ADD_ok)
      #[P, om, n', s, c, argLit, v, key, d, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hset])

  | _ => return false

private def enterEvalFrame2 (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let args := lhs.getAppArgs
  let P := args[0]!
  let om := args[1]!
  let fuel := args[2]!
  let f := args[3]!
  let exc := args[4]!
  let rt := args[5]!
  if !(← isDefEq exc (mkNone2 valTy2)) then return false
  let hrecTgt ← mkAppM ``LT.lt #[toExpr (0 : Int), mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt]
  let some hrec ← findHyp2 hrecTgt | return false
  let ptrM ← mkFreshExprMVar natTy2
  let some hptr ← findHyp2 (← mkEq (mkApp (Lean.mkConst ``Frame.instrPtr) f) ptrM) | return false
  let pVal ← instantiateMVars ptrM
  let stkM ← mkFreshExprMVar listValTy2
  let some hstk ← findHyp2 (← mkEq (mkApp (Lean.mkConst ``Frame.stack) f) stkM) | return false
  let stkVal ← instantiateMVars stkM
  let hEnter := mkAppN (Lean.mkConst ``evalFrame_enter) #[P, om, fuel, f, rt, hrec]
  let arrTy := Lean.mkApp (Lean.mkConst ``Array [Level.zero]) valTy2
  let arrM ← mkFreshExprMVar arrTy
  let hEnt ← match ← findHyp2 (← mkEq (mkApp (Lean.mkConst ``Frame.fast) f) arrM) with
    | some hfast =>
      let arr ← instantiateMVars arrM
      pure (mkAppN (Lean.mkConst ``enterState_with_fast_of) #[f, rt, arr, pVal, stkVal, hfast, hptr, hstk])
    | none =>
      pure (mkAppN (Lean.mkConst ``enterState_eq_of) #[f, rt, pVal, stkVal, hptr, hstk])
  let hRunCong ← mkCongrArg (mkApp3 (Lean.mkConst ``PyLean.Bytecode.runLoop) P om fuel) hEnt
  let hStep ← mkEqTrans hEnter hRunCong
  commitStep2 g rhs hStep

private def abstractFast2 (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let args := lhs.getAppArgs
  let P := args[0]!
  let om := args[1]!
  let fuel := args[2]!
  let s := args[3]!
  if !s.isAppOfArity ``St.mk 2 then return false
  let regs := s.getArg! 0
  let stk := s.getArg! 1
  if !regs.isAppOfArity ``Regs.mk 4 then return false
  let fr := regs.getArg! 1
  if !fr.isAppOfArity ``Frame.mk 10 then return false
  let fastE := fr.getArg! 7
  if !fastE.isAppOfArity ``Array.setIfInBounds 4 then return false
  let arrValTy := Lean.mkApp (Lean.mkConst ``Array [Level.zero]) valTy2
  let fname ← mkFreshUserName `fastv
  let hname ← mkFreshUserName `hfastv
  let frArgs := fr.getAppArgs
  let mTy ← withLocalDeclD fname arrValTy fun fv => do
    let eqTy ← mkEq fv fastE
    withLocalDeclD hname eqTy fun hfv => do
      let fr' := mkAppN (Lean.mkConst ``Frame.mk) (frArgs.set! 7 fv)
      let regs' := mkApp4 (Lean.mkConst ``Regs.mk) (regs.getArg! 0) fr' (regs.getArg! 2) (regs.getArg! 3)
      let s' := mkApp2 (Lean.mkConst ``St.mk) regs' stk
      let lhs' := mkApp4 (Lean.mkConst ``PyLean.Bytecode.runLoop) P om fuel s'
      mkForallFVars #[fv, hfv] (← mkEq lhs' rhs)
  let m ← mkFreshExprSyntheticOpaqueMVar mTy
  g.assign (mkApp2 m fastE (← mkEqRefl fastE))
  let (_, gNext) ← m.mvarId!.introNP 2
  replaceMainGoal [gNext]
  return true

/-- Extended bytecode WP tactic alternating `abstractFast2` + `stepRunLoopExt2`
(`WPExt`, `WPExt2`, `BUILD_TUPLE` equality hyps, and O(d) fast-lookup interception)
with true single-step `bytecode_wp 1` (without modifying frozen files). -/
syntax "bytecode_wp_v4" : tactic

elab_rules : tactic
  | `(tactic| bytecode_wp_v4) => do
    let mut fuel : Nat := 1024
    while fuel > 0 do
      fuel := fuel - 1
      let goals0 ← getGoals
      if goals0.isEmpty then break
      let extProg ← withMainContext do
        let g ← getMainGoal
        let tgt := (← instantiateMVars (← g.getType)).consumeMData
        match tgt.eq? with
        | some (_, lhs, rhs) =>
          let lhs := lhs.consumeMData
          if lhs.isAppOfArity ``PyLean.Bytecode.evalFrame 6 then
            enterEvalFrame2 g lhs rhs
          else if lhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
            if ← abstractFast2 g lhs rhs then
              pure true
            else
              stepRunLoopExt2 g lhs rhs
          else if ← isDefEq lhs rhs then
            g.assign (← mkEqRefl lhs)
            replaceMainGoal []
            pure true
          else
            pure false
        | none => pure false
      if extProg then continue
      let gBefore := goals0.head!
      evalTactic (← `(tactic| bytecode_wp 1))
      let goalsAfter ← getGoals
      if goalsAfter.isEmpty then break
      if goalsAfter.head! == gBefore then break

end PyLean.Bytecode.WP
