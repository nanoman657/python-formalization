import Lean
import PyLean.Bytecode.WPExt3

/-!
`PyLean.Bytecode.WPTacticExt3Meta` — Shared `MetaM`/`TacticM` helpers for
`PyLean.Bytecode.WPTacticExt3` (`bytecode_wp_v5`), kept separate so every Lean
file stays well under 450 LOC with idiomatic Lean 4.35 formatting.
-/

namespace PyLean.Bytecode.WP.Ext3

open Lean Meta Elab Tactic
open PyLean.Bytecode
open PyLean.Bytecode.Uop

def valTy3 : Expr := Lean.mkConst ``Val
def rtTy3 : Expr := Lean.mkConst ``Rt
def errTy3 : Expr := Lean.mkConst ``Err
def codeTy3 : Expr := Lean.mkConst ``Code
def natTy3 : Expr := Lean.mkConst ``Nat
def intTy3 : Expr := Lean.mkConst ``Int
def boolTy3 : Expr := Lean.mkConst ``Bool
def strTy3 : Expr := Lean.mkConst ``String
def listValTy3 : Expr := Lean.mkApp (Lean.mkConst ``List [Level.zero]) valTy3

def mkEOk3 (σ α val s : Expr) : Expr :=
  mkAppN (Lean.mkConst ``EStateM.Result.ok [Level.zero]) #[errTy3, σ, α, val, s]

def mkNil3 (ty : Expr) : Expr := Lean.mkApp (Lean.mkConst ``List.nil [Level.zero]) ty

def mkCons3 (ty h t : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``List.cons [Level.zero]) ty h t

def mkList3 (ty : Expr) (xs : List Expr) (tail? : Option Expr := none) : Expr :=
  xs.foldr (mkCons3 ty) (tail?.getD (mkNil3 ty))

def mkSome3 (ty x : Expr) : Expr :=
  mkApp2 (Lean.mkConst ``Option.some [Level.zero]) ty x

def mkNone3 (ty : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``Option.none [Level.zero]) ty

def mkInstr3 (opName : Name) (argLit : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``Instr.mk) (Lean.mkConst opName) argLit (mkNil3 valTy3)

def mkGetElem3 (arr idx : Expr) : MetaM Expr :=
  mkAppM ``GetElem?.getElem? #[arr, idx]

private def structProjExt3? : Name → Option (Name × Nat)
  | ``St.regs => some (``St, 0)
  | ``St.stack => some (``St, 1)
  | ``Regs.rt => some (``Regs, 0)
  | ``Regs.frame => some (``Regs, 1)
  | ``Regs.prev => some (``Regs, 2)
  | ``Regs.next => some (``Regs, 3)
  | ``Frame.code => some (``Frame, 0)
  | ``Frame.globals => some (``Frame, 2)
  | ``Frame.instrPtr => some (``Frame, 5)
  | ``Frame.fast => some (``Frame, 7)
  | ``Frame.owner => some (``Frame, 9)
  | ``Rt.pendingExc => some (``Rt, 8)
  | _ => none

partial def reduceStruct3 (e : Expr) : MetaM Expr := do
  let e ← whnfCore e
  match e with
  | .letE _ _ val body _ => reduceStruct3 (body.instantiate1 val)
  | .proj sName idx inner =>
    let inner' ← reduceStruct3 inner
    if let some r ← reduceProj? (.proj sName idx inner') then
      reduceStruct3 r
    else
      return .proj sName idx inner'
  | _ =>
    if let some fn := e.getAppFn.constName? then
      if e.getAppNumArgs == 1 then
        if let some (sName, idx) := structProjExt3? fn then
          let inner' ← reduceStruct3 e.appArg!
          if let some r ← reduceProj? (.proj sName idx inner') then
            return (← reduceStruct3 r)
          else
            return .proj sName idx inner'
    return e

partial def evalNat3? (e : Expr) : MetaM (Option Nat) := do
  let e ← reduceStruct3 e
  if let some n := e.rawNatLit? then return some n
  if e.isAppOfArity ``HAdd.hAdd 6 then
    let a := e.getAppArgs
    if let (some x, some y) := (← evalNat3? a[4]!, ← evalNat3? a[5]!) then
      return some (x + y)
  if e.isAppOfArity ``Nat.add 2 then
    let a := e.getAppArgs
    if let (some x, some y) := (← evalNat3? a[0]!, ← evalNat3? a[1]!) then
      return some (x + y)
  if e.isAppOfArity ``HSub.hSub 6 then
    let a := e.getAppArgs
    if let (some x, some y) := (← evalNat3? a[4]!, ← evalNat3? a[5]!) then
      return some (x - y)
  if e.isAppOfArity ``Nat.sub 2 then
    let a := e.getAppArgs
    if let (some x, some y) := (← evalNat3? a[0]!, ← evalNat3? a[1]!) then
      return some (x - y)
  if !e.hasFVar && !e.hasMVar then
    if let some n := (← whnf e).rawNatLit? then return some n
  (Meta.evalNat e).run

partial def evalStack3 (e : Expr) : MetaM (List Expr × Expr) := do
  let e ← reduceStruct3 e
  if e.isAppOfArity ``List.cons 3 then
    let a := e.getAppArgs
    let (tl, rest) ← evalStack3 a[2]!
    return (a[1]! :: tl, rest)
  else if e.isAppOfArity ``List.nil 1 then
    return ([], e)
  else if e.isAppOfArity ``List.append 3 then
    let a := e.getAppArgs
    let (lhs, lt) ← evalStack3 a[1]!
    if lt.isAppOfArity ``List.nil 1 then
      let (rhs, rt) ← evalStack3 a[2]!
      return (lhs ++ rhs, rt)
    return ([], e)
  else if e.isAppOfArity ``HAppend.hAppend 6 then
    let a := e.getAppArgs
    let (lhs, lt) ← evalStack3 a[4]!
    if lt.isAppOfArity ``List.nil 1 then
      let (rhs, rt) ← evalStack3 a[5]!
      return (lhs ++ rhs, rt)
    return ([], e)
  else
    return ([], e)

partial def splitFuel3 (fuel : Expr) (k : Nat) : MetaM (Option Expr) := do
  if k == 0 then return some fuel
  let f ← reduceStruct3 fuel
  if f.isAppOfArity ``HAdd.hAdd 6 then
    let a := f.getAppArgs
    if let some m ← evalNat3? a[5]! then
      if m ≥ k then
        let rem := m - k
        if rem == 0 then return some a[4]!
        return some (← mkAppM ``HAdd.hAdd #[a[4]!, mkNatLit rem])
  if f.isAppOfArity ``Nat.succ 1 then
    return (← splitFuel3 f.appArg! (k - 1))
  if let some m ← evalNat3? f then
    if m ≥ k then return some (mkNatLit (m - k))
  return none

private def eqLhsHead3? (e : Expr) : Option Name :=
  match e.eq? with
  | some (_, lhs, _) => lhs.getAppFn.constName?
  | none => none

def findHyp3 (target : Expr) : MetaM (Option Expr) := do
  let lctx ← getLCtx
  let tgtHead := eqLhsHead3? target
  let run (mode : TransparencyMode) : MetaM (Option Expr) := withTransparency mode do
    for decl in lctx do
      if decl.isImplementationDetail then continue
      if let (some th, some lh) := (tgtHead, eqLhsHead3? decl.type) then
        if th != lh then continue
      let st ← saveState
      if ← isDefEq decl.type target then
        return some decl.toExpr
      st.restore
    return none
  if let some h ← run .reducible then return some h
  run .default

def findCode3 (P codeIdx : Expr) : MetaM (Option (Expr × Expr)) := do
  let c ← mkFreshExprMVar codeTy3
  if let some hc ← findHyp3 (← mkEq (← mkGetElem3 P codeIdx) (mkSome3 codeTy3 c)) then
    return some (← instantiateMVars c, hc)
  return none

def decodeInstr3 (c : Expr) (pc : Nat) : MetaM (Option (Name × Nat)) := do
  let instrsE ← whnf (mkApp (Lean.mkConst ``Code.instrs) c)
  let getW ← whnf (← mkGetElem3 instrsE (mkNatLit pc))
  if getW.isAppOfArity ``Option.some 2 then
    let ins ← whnf getW.appArg!
    if ins.isAppOfArity ``Instr.mk 3 then
      let some opName := (← whnf (ins.getArg! 0)).constName? | return none
      let some arg ← evalNat3? (ins.getArg! 1) | return none
      return some (opName, arg)
  return none

def evalName3 (c : Expr) (idx : Nat) : MetaM (Option (Expr × Expr)) := do
  let getE ← mkGetElem3 (← whnf (mkApp (Lean.mkConst ``Code.names) c)) (mkNatLit idx)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    if let .lit (.strVal s) ← whnf getW.appArg! then
      let sLit := mkStrLit s
      if ← isDefEq getE (mkSome3 strTy3 sLit) then
        return some (sLit, ← mkEqRefl (mkSome3 strTy3 sLit))
  return none

partial def resolvePendingNull3 (rtE : Expr) (visited : List FVarId := []) : MetaM (Option Expr) := do
  let pendE ← reduceStruct3 (.proj ``Rt 8 rtE)
  if let some h ← findHyp3 (← mkEq pendE (Lean.mkConst ``Val.null)) then
    return some h
  let .fvar fid ← whnfCore rtE | return none
  if visited.contains fid then return none
  for decl in (← getLCtx) do
    if decl.isImplementationDetail then continue
    if let some (_, lhs, rhs) := decl.type.eq? then
      if rhs.isFVar && rhs.fvarId! == fid then
        let lp ← reduceStruct3 (.proj ``Rt 8 lhs)
        let prev? := match lp with
          | .proj ``Rt 8 p => some p
          | _ => if lp.isAppOfArity ``Rt.pendingExc 1 then some lp.appArg! else none
        if let some prt := prev? then
          if let some hp ← resolvePendingNull3 prt (fid :: visited) then
            let hSym ← mkEqSymm decl.toExpr
            let hCong ← mkCongrArg (Lean.mkConst ``Rt.pendingExc) hSym
            return some (← mkEqTrans hCong hp)
  return none

def evalBool3? (e : Expr) : MetaM (Option Bool) := do
  let w ← if !e.hasFVar && !e.hasMVar then whnf e else reduceStruct3 e
  match w.constName? with
  | some ``Bool.true => return some true
  | some ``Bool.false => return some false
  | _ => return none

def evalValNone3? (v : Expr) : MetaM (Option (Bool × Expr)) := do
  let vW ← reduceStruct3 v
  match vW.getAppFn.constName? with
  | some ``Val.none =>
    return some (true, ← mkEqRefl (Lean.mkConst ``Val.none))
  | some ``Val.null | some ``Val.notImpl | some ``Val.ellipsis | some ``Val.bool
  | some ``Val.int | some ``Val.float | some ``Val.str | some ``Val.bytes
  | some ``Val.tagged | some ``Val.cls | some ``Val.builtin | some ``Val.methDescr
  | some ``Val.code | some ``Val.ref =>
    let eqTy ← mkEq vW (Lean.mkConst ``Val.none)
    let prf ← withLocalDeclD `h eqTy fun h =>
      mkLambdaFVars #[h] (mkApp4 (Lean.mkConst ``Val.noConfusion [Level.zero])
        (Lean.mkConst ``False) vW (Lean.mkConst ``Val.none) h)
    return some (false, prf)
  | _ => return none

def cleanSt3 (s : Expr) : MetaM Expr := do
  let s ← reduceStruct3 s
  let regs ← reduceStruct3 (.proj ``St 0 s)
  let stk ← reduceStruct3 (.proj ``St 1 s)
  let rt ← reduceStruct3 (.proj ``Regs 0 regs)
  let fr ← reduceStruct3 (.proj ``Regs 1 regs)
  let prev ← reduceStruct3 (.proj ``Regs 2 regs)
  let nextRaw ← reduceStruct3 (.proj ``Regs 3 regs)
  let nextClean ← match ← evalNat3? nextRaw with
    | some k => pure (mkNatLit k)
    | none => pure nextRaw
  let frClean ←
    if fr.isFVar then
      pure fr
    else
      let mut fields : Array Expr := #[]
      for i in [:10] do
        let fi ← reduceStruct3 (.proj ``Frame i fr)
        let fi' ← if i == 5 then
          match ← evalNat3? fi with
          | some pc => pure (mkNatLit pc)
          | none => pure fi
        else
          pure fi
        fields := fields.push fi'
      pure (mkAppN (Lean.mkConst ``Frame.mk) fields)
  let (stkItems, stkTail) ← evalStack3 stk
  let sClean := mkApp2 (Lean.mkConst ``St.mk)
    (mkApp4 (Lean.mkConst ``Regs.mk) rt frClean prev nextClean)
    (mkList3 valTy3 stkItems (some stkTail))
  if ← withTransparency .reducible (isDefEq s sClean) then return sClean
  if ← isDefEq s sClean then return sClean else return s

def commitStep3 (g : MVarId) (rhs hstep : Expr) : TacticM Bool := do
  let some (_, _, newLhs) := (← inferType hstep).eq? | return false
  let flatLhs ←
    if newLhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
      let a := newLhs.getAppArgs
      pure (mkApp4 (Lean.mkConst ``PyLean.Bytecode.runLoop) a[0]! a[1]! a[2]! (← cleanSt3 a[3]!))
    else
      pure newLhs
  let gNext ← mkFreshExprSyntheticOpaqueMVar (← mkEq flatLhs rhs)
  g.assign (← mkEqTrans hstep gNext)
  replaceMainGoal [gNext.mvarId!]
  return true

def mkRtPush3 (rt obj : Expr) : MetaM Expr := do
  let pushed ← mkAppM ``Array.push #[mkApp (Lean.mkConst ``Rt.heap) rt, obj]
  mkAppM ``Rt.mk #[
    pushed,
    mkApp (Lean.mkConst ``Rt.out) rt,
    mkApp (Lean.mkConst ``Rt.excInfo) rt,
    mkApp (Lean.mkConst ``Rt.pyRecursionRemaining) rt,
    mkApp (Lean.mkConst ``Rt.recursionLimit) rt,
    mkApp (Lean.mkConst ``Rt.nextVersion) rt,
    mkApp (Lean.mkConst ``Rt.builtinsDict) rt,
    mkApp (Lean.mkConst ``Rt.stackSpace) rt,
    mkApp (Lean.mkConst ``Rt.pendingExc) rt,
    mkApp (Lean.mkConst ``Rt.sameImmediate) rt,
    mkApp (Lean.mkConst ``Rt.emptyTuple) rt,
    mkApp (Lean.mkConst ``Rt.asyncGenFirstiter) rt,
    mkApp (Lean.mkConst ``Rt.coroOriginDepth) rt,
    mkApp (Lean.mkConst ``Rt.cRecursionReached) rt,
    mkApp (Lean.mkConst ``Rt.profile) rt]

end PyLean.Bytecode.WP.Ext3
