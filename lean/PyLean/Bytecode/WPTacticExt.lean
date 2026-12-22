import Lean
import PyLean.Bytecode.WPTactic
import PyLean.Bytecode.WPExt

/-!
`PyLean.Bytecode.WPTacticExt` — Extension tactic `bytecode_wp_v3` that alternates
`bytecode_wp` (74 opcodes) with `stepRunLoopExt` (12 new opcodes backed by `WPExt.lean`),
without modifying `WPTactic.lean`, `WP.lean`, or `Wave1..18*.lean`.
-/

namespace PyLean.Bytecode.WP

open Lean Meta Elab Tactic
open PyLean.Bytecode
open PyLean.Bytecode.Uop

private def valTyE : Expr := Lean.mkConst ``Val
private def rtTyE : Expr := Lean.mkConst ``Rt
private def errTyE : Expr := Lean.mkConst ``Err
private def codeTyE : Expr := Lean.mkConst ``Code
private def natTyE : Expr := Lean.mkConst ``Nat
private def boolTyE : Expr := Lean.mkConst ``Bool
private def strTyE : Expr := Lean.mkConst ``String
private def listValTyE : Expr := Lean.mkApp (Lean.mkConst ``List [Level.zero]) valTyE

private def mkEOkE (σ α val s : Expr) : Expr :=
  mkAppN (Lean.mkConst ``EStateM.Result.ok [Level.zero]) #[errTyE, σ, α, val, s]

private def mkNilE (ty : Expr) : Expr :=
  Lean.mkApp (Lean.mkConst ``List.nil [Level.zero]) ty

private def mkConsE (ty h t : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``List.cons [Level.zero]) ty h t

private def mkListE (ty : Expr) (xs : List Expr) (tail? : Option Expr := none) : Expr :=
  xs.foldr (mkConsE ty) (tail?.getD (mkNilE ty))

private def mkAppendE (ty lhs rhs : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``List.append [Level.zero]) ty lhs rhs

private def mkSomeE (ty x : Expr) : Expr :=
  mkApp2 (Lean.mkConst ``Option.some [Level.zero]) ty x

private def mkInstrE (opName : Name) (argLit : Expr) : Expr :=
  mkApp3 (Lean.mkConst ``Instr.mk) (Lean.mkConst opName) argLit (mkNilE valTyE)

private def mkGetElemE (arr idx : Expr) : MetaM Expr :=
  mkAppM ``GetElem?.getElem? #[arr, idx]

private def structProjExt? : Name → Option (Name × Nat)
  | ``St.regs => some (``St, 0)
  | ``St.stack => some (``St, 1)
  | ``Regs.rt => some (``Regs, 0)
  | ``Regs.frame => some (``Regs, 1)
  | ``Regs.next => some (``Regs, 3)
  | ``Frame.code => some (``Frame, 0)
  | ``Frame.globals => some (``Frame, 2)
  | ``Frame.builtins => some (``Frame, 3)
  | _ => none

private partial def reduceStructE (e : Expr) : MetaM Expr := do
  let e ← whnfCore e
  match e with
  | .letE _ _ val body _ => reduceStructE (body.instantiate1 val)
  | .proj sName idx inner =>
    let inner' ← reduceStructE inner
    if let some r ← reduceProj? (.proj sName idx inner') then
      reduceStructE r
    else
      return .proj sName idx inner'
  | _ =>
    if let some fn := e.getAppFn.constName? then
      if e.getAppNumArgs == 1 then
        if let some (sName, idx) := structProjExt? fn then
          let inner' ← reduceStructE e.appArg!
          if let some r ← reduceProj? (.proj sName idx inner') then
            return (← reduceStructE r)
          else
            return .proj sName idx inner'
    return e

private partial def evalNatE? (e : Expr) : MetaM (Option Nat) := do
  let e ← reduceStructE e
  if let some n := e.rawNatLit? then return some n
  if e.isAppOfArity ``HAdd.hAdd 6 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNatE? args[4]!, ← evalNatE? args[5]!) then
      return some (a + b)
  if e.isAppOfArity ``Nat.add 2 then
    let args := e.getAppArgs
    if let (some a, some b) := (← evalNatE? args[0]!, ← evalNatE? args[1]!) then
      return some (a + b)
  if !e.hasFVar && !e.hasMVar then
    let w ← whnf e
    if let some n := w.rawNatLit? then return some n
  (Meta.evalNat e).run

private partial def evalStackE (e : Expr) : MetaM (List Expr × Expr) := do
  let e ← reduceStructE e
  if e.isAppOfArity ``List.cons 3 then
    let args := e.getAppArgs
    let (tl, rest) ← evalStackE args[2]!
    return (args[1]! :: tl, rest)
  else if e.isAppOfArity ``List.nil 1 then
    return ([], e)
  else if e.isAppOfArity ``List.append 3 then
    let args := e.getAppArgs
    let (lhs, ltail) ← evalStackE args[1]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← evalStackE args[2]!
      return (lhs ++ rhs, rtail)
    return ([], e)
  else if e.isAppOfArity ``HAppend.hAppend 6 then
    let args := e.getAppArgs
    let (lhs, ltail) ← evalStackE args[4]!
    if ltail.isAppOfArity ``List.nil 1 then
      let (rhs, rtail) ← evalStackE args[5]!
      return (lhs ++ rhs, rtail)
    return ([], e)
  else
    return ([], e)

private partial def splitFuelE (fuel : Expr) (k : Nat) : MetaM (Option Expr) := do
  if k == 0 then return some fuel
  let f ← reduceStructE fuel
  if f.isAppOfArity ``HAdd.hAdd 6 then
    let args := f.getAppArgs
    if let some m ← evalNatE? args[5]! then
      if m ≥ k then
        let rem := m - k
        if rem == 0 then return some args[4]!
        return some (← mkAppM ``HAdd.hAdd #[args[4]!, mkNatLit rem])
  if f.isAppOfArity ``Nat.succ 1 then
    return (← splitFuelE f.appArg! (k - 1))
  if let some m ← evalNatE? f then
    if m ≥ k then return some (mkNatLit (m - k))
  return none

private def findHypE (target : Expr) : MetaM (Option Expr) := do
  let lctx ← getLCtx
  let run (mode : TransparencyMode) : MetaM (Option Expr) := withTransparency mode do
    for decl in lctx do
      if decl.isImplementationDetail then continue
      let st ← saveState
      if ← isDefEq decl.type target then
        return some decl.toExpr
      st.restore
    return none
  if let some h ← run .reducible then return some h
  run .default

private def findCodeE (P codeIdx : Expr) : MetaM (Option (Expr × Expr)) := do
  let c ← mkFreshExprMVar codeTyE
  let getE ← mkGetElemE P codeIdx
  let tgt ← mkEq getE (mkSomeE codeTyE c)
  if let some hc ← findHypE tgt then
    return some (← instantiateMVars c, hc)
  return none

private def decodeInstrE (c : Expr) (pc : Nat) : MetaM (Option (Name × Nat)) := do
  let instrsE ← whnf (mkApp (Lean.mkConst ``Code.instrs) c)
  let getE ← mkGetElemE instrsE (mkNatLit pc)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    let ins ← whnf getW.appArg!
    if ins.isAppOfArity ``Instr.mk 3 then
      let opW ← whnf (ins.getArg! 0)
      let some opName := opW.constName? | return none
      let some arg ← evalNatE? (ins.getArg! 1) | return none
      return some (opName, arg)
  return none

private def evalNameE (c : Expr) (idx : Nat) : MetaM (Option (Expr × Expr)) := do
  let namesE ← whnf (mkApp (Lean.mkConst ``Code.names) c)
  let getE ← mkGetElemE namesE (mkNatLit idx)
  let getW ← whnf getE
  if getW.isAppOfArity ``Option.some 2 then
    let nmE ← whnf getW.appArg!
    if let .lit (.strVal s) := nmE then
      let sLit := mkStrLit s
      if ← isDefEq getE (mkSomeE strTyE sLit) then
        return some (sLit, ← mkEqRefl (mkSomeE strTyE sLit))
  return none

private def commitStepE (g : MVarId) (rhs hstep : Expr) : TacticM Bool := do
  let eqTy ← inferType hstep
  let some (_, _, newLhs) := eqTy.eq? | return false
  let gNext ← mkFreshExprSyntheticOpaqueMVar (← mkEq newLhs rhs)
  g.assign (← mkEqTrans hstep gNext)
  replaceMainGoal [gNext.mvarId!]
  return true

/-- Advance a single `runLoop` step for any of the 12 new opcodes backed by `WPExt.lean`. -/
private def stepRunLoopExt (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let args := lhs.getAppArgs
  let P := args[0]!
  let om := args[1]!
  let fuel := args[2]!
  let s := args[3]!
  let regs ← reduceStructE (.proj ``St 0 s)
  let stk ← reduceStructE (.proj ``St 1 s)
  let rt ← reduceStructE (.proj ``Regs 0 regs)
  let fr ← reduceStructE (.proj ``Regs 1 regs)
  let nextE ← reduceStructE (.proj ``Regs 3 regs)
  let codeIdx ← reduceStructE (.proj ``Frame 0 fr)
  let glob ← reduceStructE (.proj ``Frame 2 fr)
  let bltn ← reduceStructE (.proj ``Frame 3 fr)
  let some pc ← evalNatE? nextE | return false
  let some (c, hc) ← findCodeE P codeIdx | return false
  let some (opName, opArg) ← decodeInstrE c pc | return false
  let argLit := mkNatLit opArg
  let (stkItems, stkTail) ← evalStackE stk
  let flatStack := mkListE valTyE stkItems (some stkTail)
  let mkHi := do
    let expectedIns := mkSomeE (Lean.mkConst ``Instr) (mkInstrE opName argLit)
    let getIns ← mkGetElemE (mkApp (Lean.mkConst ``Code.instrs) c) (mkNatLit pc)
    if !(← isDefEq getIns expectedIns) then return none
    return some (← mkEqRefl expectedIns)
  let some n' ← splitFuelE fuel 1 | return false

  match opName with
  | ``Op.CALL_INTRINSIC_1 =>
    let v :: restItems := stkItems | return false
    let rest := mkListE valTyE restItems (some stkTail)
    let expectedStk := mkConsE valTyE v rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let resM ← mkFreshExprMVar valTyE
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx =>
      withLocalDeclD `fr (Lean.mkConst ``Frame) fun frVar => do
        let callE := mkAppN (Lean.mkConst ``ObjModel.intrinsic1) #[om, ctx, frVar, argLit, v, rt]
        mkForallFVars #[ctx, frVar] (← mkEq callE (mkEOkE rtTyE valTyE resM rtM))
    let some hcall ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_CALL_INTRINSIC_1_ok)
      #[P, om, n', s, c, argLit, v, ← instantiateMVars resM, rest, ← instantiateMVars rtM, hc, hi, hst, hcall])

  | ``Op.DELETE_ATTR =>
    let owner :: restItems := stkItems | return false
    let rest := mkListE valTyE restItems (some stkTail)
    let expectedStk := mkConsE valTyE owner rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some (nmLit, hname) ← evalNameE c opArg | return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.delAttr) #[om, ctx, owner, nmLit, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hdel ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_DELETE_ATTR_ok)
      #[P, om, n', s, c, argLit, nmLit, owner, rest, ← instantiateMVars rtM, hc, hi, hst, hname, hdel])

  | ``Op.MAKE_FUNCTION =>
    let codeVal :: restItems := stkItems | return false
    let rest := mkListE valTyE restItems (some stkTail)
    let expectedStk := mkConsE valTyE codeVal rest
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let fnM ← mkFreshExprMVar valTyE
    let rtM ← mkFreshExprMVar rtTyE
    let bodyE := mkAppN (Lean.mkConst ``makeFuncBody) #[P, glob, bltn, codeVal, rt]
    let tgt ← mkEq bodyE (mkEOkE rtTyE valTyE fnM rtM)
    let some hmk ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_MAKE_FUNCTION_ok_ext)
      #[P, om, n', s, c, argLit, codeVal, ← instantiateMVars fnM, rest, ← instantiateMVars rtM, hc, hi, hst, hmk])

  | ``Op.SET_FUNCTION_ATTRIBUTE =>
    let fnVal :: attr :: restItems := stkItems | return false
    let rest := mkListE valTyE restItems (some stkTail)
    let expectedStk := mkConsE valTyE fnVal (mkConsE valTyE attr rest)
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let bodyE := mkAppN (Lean.mkConst ``setFuncAttrBody) #[argLit, attr, fnVal, rt]
    let tgt ← mkEq bodyE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some hset ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_SET_FUNCTION_ATTRIBUTE_ok)
      #[P, om, n', s, c, argLit, fnVal, attr, rest, ← instantiateMVars rtM, hc, hi, hst, hset])

  | ``Op.WITH_EXCEPT_START =>
    let val :: x4 :: x3 :: exitSelf :: exitFunc :: restItems := stkItems | return false
    let rest := mkListE valTyE restItems (some stkTail)
    let expectedStk := mkConsE valTyE val (mkConsE valTyE x4 (mkConsE valTyE x3
      (mkConsE valTyE exitSelf (mkConsE valTyE exitFunc rest))))
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let resM ← mkFreshExprMVar valTyE
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``withExceptStartBody) #[om, ctx, exitFunc, exitSelf, val, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE valTyE resM rtM))
    let some hcall ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_WITH_EXCEPT_START_ok)
      #[P, om, n', s, c, argLit, val, x4, x3, exitSelf, exitFunc,
        ← instantiateMVars resM, rest, ← instantiateMVars rtM, hc, hi, hst, hcall])

  | ``Op.LIST_APPEND =>
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let v := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let lst := stkItems[opArg]!
    let below := mkListE valTyE (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkListE valTyE mid
    let expectedStk := mkAppendE valTyE (mkConsE valTyE v (mkAppendE valTyE midE (mkConsE valTyE lst (mkNilE valTyE)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let callE := mkApp3 (Lean.mkConst ``listAppend) lst v rt
    let tgt ← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM)
    let some happ ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_LIST_APPEND_ok)
      #[P, om, n', s, c, argLit, v, lst, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, happ])

  | ``Op.LIST_EXTEND =>
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let it := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let lst := stkItems[opArg]!
    let below := mkListE valTyE (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkListE valTyE mid
    let expectedStk := mkAppendE valTyE (mkConsE valTyE it (mkAppendE valTyE midE (mkConsE valTyE lst (mkNilE valTyE)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.listExtend) #[om, ctx, lst, it, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hext ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_LIST_EXTEND_ok)
      #[P, om, n', s, c, argLit, it, lst, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hext])

  | ``Op.DICT_UPDATE =>
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let upd := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let d := stkItems[opArg]!
    let below := mkListE valTyE (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkListE valTyE mid
    let expectedStk := mkAppendE valTyE (mkConsE valTyE upd (mkAppendE valTyE midE (mkConsE valTyE d (mkNilE valTyE)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.dictUpdate) #[om, ctx, d, upd, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hupd ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_DICT_UPDATE_ok)
      #[P, om, n', s, c, argLit, upd, d, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hupd])

  | ``Op.SET_UPDATE =>
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let it := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let s0 := stkItems[opArg]!
    let below := mkListE valTyE (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkListE valTyE mid
    let expectedStk := mkAppendE valTyE (mkConsE valTyE it (mkAppendE valTyE midE (mkConsE valTyE s0 (mkNilE valTyE)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.setUpdate) #[om, ctx, s0, it, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hupd ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_SET_UPDATE_ok)
      #[P, om, n', s, c, argLit, it, s0, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hupd])

  | ``Op.SET_ADD =>
    if opArg < 1 || stkItems.length < opArg + 1 then return false
    let v := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let s0 := stkItems[opArg]!
    let below := mkListE valTyE (stkItems.drop (opArg + 1)) (some stkTail)
    let midE := mkListE valTyE mid
    let expectedStk := mkAppendE valTyE (mkConsE valTyE v (mkAppendE valTyE midE (mkConsE valTyE s0 (mkNilE valTyE)))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let exTgt ← mkEq (mkApp2 (Lean.mkConst ``isExactSet) s0 rt) (mkEOkE rtTyE boolTyE (Lean.mkConst ``Bool.true) rt)
    let some hex ← findHypE exTgt | return false
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``setAdd) #[om, ctx, s0, v, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hadd ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_SET_ADD_ok)
      #[P, om, n', s, c, argLit, v, s0, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hex, hadd])

  | ``Op.DICT_MERGE =>
    if opArg < 1 || stkItems.length < opArg + 4 then return false
    let upd := stkItems[0]!
    let mid := (stkItems.drop 1).take (opArg - 1)
    let d := stkItems[opArg]!
    let x2 := stkItems[opArg + 1]!
    let x1 := stkItems[opArg + 2]!
    let callable := stkItems[opArg + 3]!
    let below := mkListE valTyE (stkItems.drop (opArg + 4)) (some stkTail)
    let midE := mkListE valTyE mid
    let tail4 := mkListE valTyE [d, x2, x1, callable]
    let expectedStk := mkAppendE valTyE (mkConsE valTyE upd (mkAppendE valTyE midE tail4)) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let optNoneVal := Lean.mkApp (Lean.mkConst ``Option.none [Level.zero]) valTyE
    let optValTy := Lean.mkApp (Lean.mkConst ``Option [Level.zero]) valTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``ObjModel.dictMerge) #[om, ctx, d, upd, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE optValTy optNoneVal rtM))
    let some hmerge ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_DICT_MERGE_ok)
      #[P, om, n', s, c, argLit, upd, d, x1, x2, callable, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hmerge])

  | ``Op.MAP_ADD =>
    if opArg < 1 || stkItems.length < opArg + 2 then return false
    let v := stkItems[0]!
    let key := stkItems[1]!
    let mid := (stkItems.drop 2).take (opArg - 1)
    let d := stkItems[opArg + 1]!
    let below := mkListE valTyE (stkItems.drop (opArg + 2)) (some stkTail)
    let midE := mkListE valTyE mid
    let expectedStk := mkAppendE valTyE (mkConsE valTyE v (mkConsE valTyE key (mkAppendE valTyE midE (mkConsE valTyE d (mkNilE valTyE))))) below
    if !(← isDefEq flatStack expectedStk) then return false
    let some hi ← mkHi | return false
    let rtM ← mkFreshExprMVar rtTyE
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      let callE := mkAppN (Lean.mkConst ``dictSet) #[om, ctx, d, key, v, rt]
      mkForallFVars #[ctx] (← mkEq callE (mkEOkE rtTyE (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rtM))
    let some hset ← findHypE tgt | return false
    let hst ← mkEqRefl expectedStk
    let hlen ← mkEqRefl argLit
    commitStepE g rhs (mkAppN (Lean.mkConst ``runLoop_MAP_ADD_ok)
      #[P, om, n', s, c, argLit, v, key, d, midE, below, ← instantiateMVars rtM, hc, hi, hst, hlen, hset])

  | _ => return false

/-- Extended bytecode WP tactic alternating `bytecode_wp` (74 opcodes) with
`stepRunLoopExt` (12 opcodes in `WPExt.lean`). -/
syntax "bytecode_wp_v3" : tactic

elab_rules : tactic
  | `(tactic| bytecode_wp_v3) => do
    let mut fuel : Nat := 256
    while fuel > 0 do
      fuel := fuel - 1
      evalTactic (← `(tactic| bytecode_wp))
      let goals ← getGoals
      if goals.isEmpty then break
      let progressed ← withMainContext do
        let g ← getMainGoal
        let tgt := (← instantiateMVars (← g.getType)).consumeMData
        match tgt.eq? with
        | some (_, lhs, rhs) =>
          let lhs := lhs.consumeMData
          if lhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
            stepRunLoopExt g lhs rhs
          else if ← isDefEq lhs rhs then
            g.assign (← mkEqRefl lhs)
            replaceMainGoal []
            pure true
          else
            pure false
        | none => pure false
      if !progressed then break

end PyLean.Bytecode.WP
