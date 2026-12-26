import Lean
import PyLean.Bytecode.WPTacticExt2
import PyLean.Bytecode.WPTacticExt3Meta
import PyLean.Bytecode.WPExt3

/-!
`PyLean.Bytecode.WPTacticExt3` — Extension tactic `bytecode_wp_v5` alternating
`stepRunLoopExt3` (single-prefix `EXTENDED_ARG` fused dispatch + `GET_LEN`,
`UNPACK_EX`, `MATCH_KEYS`, `MATCH_SEQUENCE`, `DELETE_GLOBAL`, `DELETE_DEREF`,
`BUILD_LIST_eq`) with `bytecode_wp_v4` (no frozen files edited).
-/

namespace PyLean.Bytecode.WP

open Lean Meta Elab Tactic
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP.Ext3

private def stepExt1 (g : MVarId) (P om n' s c hc rhs rt flatStack : Expr)
    (stkItems : List Expr) (stkTail : Expr) (pc ext : Nat) : TacticM Bool := do
  let some (nextOp, rawArg) ← decodeInstr3 c (pc + 1) | return false
  if nextOp == ``Op.EXTENDED_ARG then return false
  let extLit := mkNatLit ext
  let rawArgLit := mkNatLit rawArg
  let fullArgLit := mkNatLit ((ext <<< 8) ||| rawArg)
  let instrsE := mkApp (Lean.mkConst ``Code.instrs) c
  let expExt := mkSome3 (Lean.mkConst ``Instr) (mkInstr3 ``Op.EXTENDED_ARG extLit)
  if !(← isDefEq (← mkGetElem3 instrsE (mkNatLit pc)) expExt) then return false
  let hext ← mkEqRefl expExt
  let expHi := mkSome3 (Lean.mkConst ``Instr) (mkInstr3 nextOp rawArgLit)
  if !(← isDefEq (← mkGetElem3 instrsE (mkNatLit (pc + 1))) expHi) then return false
  let hi ← mkEqRefl expHi
  let lhsArg ← mkAppM ``HOr.hOr #[← mkAppM ``HShiftLeft.hShiftLeft #[extLit, mkNatLit 8], rawArgLit]
  let harg ← if ← isDefEq lhsArg fullArgLit then
    mkEqRefl fullArgLit
  else
    mkDecideProof (← mkEq lhsArg fullArgLit)
  match nextOp with
  | ``Op.LOAD_CONST =>
    let kM ← mkFreshExprMVar valTy3
    let got ← mkGetElem3 (mkApp (Lean.mkConst ``Code.consts) c) fullArgLit
    if !(← whnf got).isAppOfArity ``Option.some 2 then return false
    if !(← isDefEq got (mkSome3 valTy3 kM)) then return false
    let k ← instantiateMVars kM
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_LOAD_CONST_ext1)
      #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, k, hc, hext, hi, harg,
        ← mkEqRefl (mkSome3 valTy3 k)])
  | ``Op.JUMP_FORWARD =>
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_JUMP_FORWARD_ext1)
      #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, hc, hext, hi, harg])
  | ``Op.JUMP_BACKWARD =>
    let some hpend ← resolvePendingNull3 rt | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_JUMP_BACKWARD_ext1)
      #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, hc, hext, hi, harg, hpend])
  | ``Op.JUMP_BACKWARD_NO_INTERRUPT =>
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_JUMP_BACKWARD_NO_INTERRUPT_ext1)
      #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, hc, hext, hi, harg])
  | ``Op.POP_JUMP_IF_FALSE | ``Op.POP_JUMP_IF_TRUE =>
    let top :: restItems := stkItems | return false
    let topW ← reduceStruct3 top
    if !topW.isAppOfArity ``Val.bool 1 then return false
    let bExpr := topW.appArg!
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 (Lean.mkApp (Lean.mkConst ``Val.bool) bExpr) rest
    if !(← isDefEq flatStack expStk) then return false
    let hst ← mkEqRefl expStk
    let isFalse := nextOp == ``Op.POP_JUMP_IF_FALSE
    let baseNm := if isFalse then ``runLoop_POP_JUMP_IF_FALSE_ext1 else ``runLoop_POP_JUMP_IF_TRUE_ext1
    let eqNm := if isFalse then ``runLoop_POP_JUMP_IF_FALSE_eq_ext1 else ``runLoop_POP_JUMP_IF_TRUE_eq_ext1
    if (← evalBool3? bExpr).isSome then
      commitStep3 g rhs (mkAppN (Lean.mkConst baseNm)
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, bExpr, rest, hc, hext, hi, harg, hst])
    else if let some hb ← findHyp3 (← mkEq bExpr (Lean.mkConst ``Bool.true)) then
      commitStep3 g rhs (mkAppN (Lean.mkConst eqNm)
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, bExpr, Lean.mkConst ``Bool.true, rest,
          hc, hext, hi, harg, hst, hb])
    else if let some hb ← findHyp3 (← mkEq bExpr (Lean.mkConst ``Bool.false)) then
      commitStep3 g rhs (mkAppN (Lean.mkConst eqNm)
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, bExpr, Lean.mkConst ``Bool.false, rest,
          hc, hext, hi, harg, hst, hb])
    else
      return false
  | ``Op.POP_JUMP_IF_NONE | ``Op.POP_JUMP_IF_NOT_NONE =>
    let v :: restItems := stkItems | return false
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 v rest
    if !(← isDefEq flatStack expStk) then return false
    let hst ← mkEqRefl expStk
    let isNoneOp := nextOp == ``Op.POP_JUMP_IF_NONE
    let eqNm := if isNoneOp then ``runLoop_POP_JUMP_IF_NONE_eq_ext1 else ``runLoop_POP_JUMP_IF_NOT_NONE_eq_ext1
    let neNm := if isNoneOp then ``runLoop_POP_JUMP_IF_NONE_ne_ext1 else ``runLoop_POP_JUMP_IF_NOT_NONE_ne_ext1
    if let some (isN, prf) ← evalValNone3? v then
      commitStep3 g rhs (mkAppN (Lean.mkConst (if isN then eqNm else neNm))
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, v, rest, hc, hext, hi, harg, hst, prf])
    else if let some hv ← findHyp3 (← mkEq v (Lean.mkConst ``Val.none)) then
      commitStep3 g rhs (mkAppN (Lean.mkConst eqNm)
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, v, rest, hc, hext, hi, harg, hst, hv])
    else if let some hv ← findHyp3 (Lean.mkApp (Lean.mkConst ``Not) (← mkEq v (Lean.mkConst ``Val.none))) then
      commitStep3 g rhs (mkAppN (Lean.mkConst neNm)
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, v, rest, hc, hext, hi, harg, hst, hv])
    else
      return false
  | ``Op.FOR_ITER =>
    let idx :: iter :: restItems := stkItems | return false
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 idx (mkCons3 valTy3 iter rest)
    if !(← isDefEq flatStack expStk) then return false
    let hst ← mkEqRefl expStk
    let pairTy ← mkAppM ``Prod #[valTy3, valTy3]
    let optPairTy := Lean.mkApp (Lean.mkConst ``Option [Level.zero]) pairTy
    let rtDoneM ← mkFreshExprMVar rtTy3
    let tgtDone ← withLocalDeclD `e (Lean.mkConst ``Env) fun e => do
      mkForallFVars #[e] (← mkEq (mkApp4 (Lean.mkConst ``virtualNext) e iter idx rt)
        (mkEOk3 rtTy3 optPairTy (mkNone3 pairTy) rtDoneM))
    if let some hdone ← findHyp3 tgtDone then
      return ← commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_FOR_ITER_done_ext1)
        #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, idx, iter, rest,
          ← instantiateMVars rtDoneM, hc, hext, hi, harg, hst, hdone])
    let vM ← mkFreshExprMVar valTy3
    let idx'M ← mkFreshExprMVar valTy3
    let rtNextM ← mkFreshExprMVar rtTy3
    let tgtNext ← withLocalDeclD `e (Lean.mkConst ``Env) fun e => do
      let pairE ← mkAppM ``Prod.mk #[vM, idx'M]
      mkForallFVars #[e] (← mkEq (mkApp4 (Lean.mkConst ``virtualNext) e iter idx rt)
        (mkEOk3 rtTy3 optPairTy (mkSome3 pairTy pairE) rtNextM))
    let some hnext ← findHyp3 tgtNext | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_FOR_ITER_next_ext1)
      #[P, om, n', s, c, extLit, rawArgLit, fullArgLit, idx, iter,
        ← instantiateMVars vM, ← instantiateMVars idx'M, rest, ← instantiateMVars rtNextM,
        hc, hext, hi, harg, hst, hnext])
  | _ => return false

private def stepRunLoopExt3 (g : MVarId) (lhs rhs : Expr) : TacticM Bool := do
  let a := lhs.getAppArgs
  let P := a[0]!
  let om := a[1]!
  let fuel := a[2]!
  let s := a[3]!
  let regs ← reduceStruct3 (.proj ``St 0 s)
  let stk ← reduceStruct3 (.proj ``St 1 s)
  let rt ← reduceStruct3 (.proj ``Regs 0 regs)
  let fr ← reduceStruct3 (.proj ``Regs 1 regs)
  let some pc ← evalNat3? (← reduceStruct3 (.proj ``Regs 3 regs)) | return false
  let some (c, hc) ← findCode3 P (← reduceStruct3 (.proj ``Frame 0 fr)) | return false
  let some (opName, opArg) ← decodeInstr3 c pc | return false
  let some n' ← splitFuel3 fuel 1 | return false
  let argLit := mkNatLit opArg
  let (stkItems, stkTail) ← evalStack3 stk
  let flatStack := mkList3 valTy3 stkItems (some stkTail)
  let mkHi := do
    let exp := mkSome3 (Lean.mkConst ``Instr) (mkInstr3 opName argLit)
    if !(← isDefEq (← mkGetElem3 (mkApp (Lean.mkConst ``Code.instrs) c) (mkNatLit pc)) exp) then
      return none
    return some (← mkEqRefl exp)
  match opName with
  | ``Op.EXTENDED_ARG =>
    stepExt1 g P om n' s c hc rhs rt flatStack stkItems stkTail pc opArg
  | ``Op.GET_LEN =>
    let o :: restItems := stkItems | return false
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 o rest
    if !(← isDefEq flatStack expStk) then return false
    let some hi ← mkHi | return false
    let kM ← mkFreshExprMVar intTy3
    let rtM ← mkFreshExprMVar rtTy3
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      mkForallFVars #[ctx] (← mkEq (mkApp4 (Lean.mkConst ``ObjModel.length) om ctx o rt)
        (mkEOk3 rtTy3 intTy3 kM rtM))
    let some hlen ← findHyp3 tgt | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_GET_LEN_ok)
      #[P, om, n', s, c, argLit, o, ← instantiateMVars kM, rest, ← instantiateMVars rtM,
        hc, hi, ← mkEqRefl expStk, hlen])
  | ``Op.UNPACK_EX =>
    let seq :: restItems := stkItems | return false
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 seq rest
    if !(← isDefEq flatStack expStk) then return false
    let some hi ← mkHi | return false
    let itemsM ← mkFreshExprMVar listValTy3
    let rtM ← mkFreshExprMVar rtTy3
    let bLit := mkNatLit (opArg &&& 255)
    let aLit := mkNatLit (opArg >>> 8)
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      mkForallFVars #[ctx] (← mkEq
        (mkAppN (Lean.mkConst ``unpackIterable) #[om, ctx, seq, bLit, mkSome3 natTy3 aLit, rt])
        (mkEOk3 rtTy3 listValTy3 itemsM rtM))
    let some hunp ← findHyp3 tgt | return false
    let items ← instantiateMVars itemsM
    let cntLit := mkNatLit ((opArg &&& 255) + 1 + (opArg >>> 8))
    let rhsLen ← mkAppM ``HAdd.hAdd #[
      ← mkAppM ``HAdd.hAdd #[← mkAppM ``HAnd.hAnd #[argLit, mkNatLit 255], mkNatLit 1],
      ← mkAppM ``HShiftRight.hShiftRight #[argLit, mkNatLit 8]]
    if !(← isDefEq (← mkAppM ``List.length #[items]) cntLit) then return false
    let hRhs ← if ← isDefEq cntLit rhsLen then mkEqRefl cntLit else mkDecideProof (← mkEq cntLit rhsLen)
    let hlen ← mkEqTrans (← mkEqRefl cntLit) hRhs
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_UNPACK_EX_ok)
      #[P, om, n', s, c, argLit, seq, items, rest, ← instantiateMVars rtM,
        hc, hi, ← mkEqRefl expStk, hunp, hlen])
  | ``Op.MATCH_KEYS =>
    let keys :: subj :: restItems := stkItems | return false
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 keys (mkCons3 valTy3 subj rest)
    if !(← isDefEq flatStack expStk) then return false
    let some hi ← mkHi | return false
    let resM ← mkFreshExprMVar valTy3
    let rtM ← mkFreshExprMVar rtTy3
    let tgt ← withLocalDeclD `ctx (Lean.mkConst ``Ctx) fun ctx => do
      mkForallFVars #[ctx] (← mkEq (mkAppN (Lean.mkConst ``ObjModel.matchKeys) #[om, ctx, subj, keys, rt])
        (mkEOk3 rtTy3 valTy3 resM rtM))
    let some hmk ← findHyp3 tgt | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_MATCH_KEYS_ok)
      #[P, om, n', s, c, argLit, subj, keys, ← instantiateMVars resM, rest, ← instantiateMVars rtM,
        hc, hi, ← mkEqRefl expStk, hmk])
  | ``Op.MATCH_SEQUENCE =>
    let subj :: restItems := stkItems | return false
    let rest := mkList3 valTy3 restItems (some stkTail)
    let expStk := mkCons3 valTy3 subj rest
    if !(← isDefEq flatStack expStk) then return false
    let some hi ← mkHi | return false
    let bM ← mkFreshExprMVar boolTy3
    let rtM ← mkFreshExprMVar rtTy3
    let some hseq ← findHyp3 (← mkEq (mkApp3 (Lean.mkConst ``ObjModel.isSequence) om subj rt)
      (mkEOk3 rtTy3 boolTy3 bM rtM)) | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_MATCH_SEQUENCE_ok)
      #[P, om, n', s, c, argLit, subj, ← instantiateMVars bM, rest, ← instantiateMVars rtM,
        hc, hi, ← mkEqRefl expStk, hseq])
  | ``Op.DELETE_GLOBAL =>
    let some (nmLit, hname) ← evalName3 c opArg | return false
    let some hi ← mkHi | return false
    let glob ← reduceStruct3 (.proj ``Frame 2 fr)
    let rtM ← mkFreshExprMVar rtTy3
    let some hpop ← findHyp3 (← mkEq (mkApp3 (Lean.mkConst ``dictPopStr) glob nmLit rt)
      (mkEOk3 rtTy3 boolTy3 (Lean.mkConst ``Bool.true) rtM)) | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_DELETE_GLOBAL_ok)
      #[P, om, n', s, c, argLit, nmLit, ← instantiateMVars rtM, hc, hi, hname, hpop])
  | ``Op.DELETE_DEREF =>
    let fastE ← reduceStruct3 (.proj ``Frame 7 fr)
    let cellM ← mkFreshExprMVar valTy3
    let some hloc ← findHyp3 (← mkEq (← mkGetElem3 fastE argLit) (mkSome3 valTy3 cellM)) | return false
    let cell ← instantiateMVars cellM
    let oldM ← mkFreshExprMVar valTy3
    let rt1M ← mkFreshExprMVar rtTy3
    let rt2M ← mkFreshExprMVar rtTy3
    let some hget ← findHyp3 (← mkEq (mkApp2 (Lean.mkConst ``cellGet) cell rt)
      (mkEOk3 rtTy3 valTy3 oldM rt1M)) | return false
    let old ← instantiateMVars oldM
    let rt1 ← instantiateMVars rt1M
    let some hnn ← findHyp3 (← mkEq (← mkAppM ``BEq.beq #[old, Lean.mkConst ``Val.null])
      (Lean.mkConst ``Bool.false)) | return false
    let some hset ← findHyp3 (← mkEq (mkApp3 (Lean.mkConst ``cellSet) cell (Lean.mkConst ``Val.null) rt1)
      (mkEOk3 rtTy3 (Lean.mkConst ``Unit) (Lean.mkConst ``Unit.unit) rt2M)) | return false
    let some hi ← mkHi | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_DELETE_DEREF_ok)
      #[P, om, n', s, c, argLit, cell, old, rt1, ← instantiateMVars rt2M, hc, hi, hloc, hget, hnn, hset])
  | ``Op.BUILD_LIST =>
    if stkItems.length < opArg then return false
    let vs := (stkItems.take opArg).reverse
    let rest := mkList3 valTy3 (stkItems.drop opArg) (some stkTail)
    let vsList := mkList3 valTy3 vs
    let expStk ← mkAppM ``List.append #[← mkAppM ``List.reverse #[vsList], rest]
    if !(← isDefEq flatStack expStk) then return false
    let rtPush ← mkRtPush3 rt (Lean.mkApp (Lean.mkConst ``Obj.list) (← mkAppM ``List.toArray #[vsList]))
    let rtM ← mkFreshExprMVar rtTy3
    let some hrt ← findHyp3 (← mkEq rtPush rtM) | return false
    let some hi ← mkHi | return false
    commitStep3 g rhs (mkAppN (Lean.mkConst ``runLoop_BUILD_LIST_eq)
      #[P, om, n', s, c, argLit, vsList, rest, ← instantiateMVars rtM, hc, hi,
        ← mkEqRefl expStk, ← mkEqRefl argLit, hrt])
  | _ => return false

/-- Extended bytecode WP tactic alternating `stepRunLoopExt3` (`EXTENDED_ARG`
fused jumps/loops/consts + `GET_LEN`/`UNPACK_EX`/`MATCH_KEYS`/`MATCH_SEQUENCE`/
`DELETE_GLOBAL`/`DELETE_DEREF`/`BUILD_LIST_eq`) with `bytecode_wp_v4`. -/
syntax "bytecode_wp_v5" : tactic

elab_rules : tactic
  | `(tactic| bytecode_wp_v5) => do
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
          if lhs.isAppOfArity ``PyLean.Bytecode.runLoop 4 then
            stepRunLoopExt3 g lhs rhs
          else
            pure false
        | none => pure false
      if extProg then continue
      let gBefore := goals0.head!
      evalTactic (← `(tactic| bytecode_wp_v4))
      let goalsAfter ← getGoals
      if goalsAfter.isEmpty then break
      if goalsAfter.head! == gBefore then break

end PyLean.Bytecode.WP
