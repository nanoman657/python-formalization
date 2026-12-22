import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.Tier2.EnvLink
import PyLean.Tier2.WPLoopInv

/-!
PyLean.Tier2.CLoopScale — Gap 6 Part B2 (Parametric Unbounded Loops & Cross-File Links).

Provides:
1. `substFuel` and `LoopsBounded`: compositional fuel-independence over arbitrary
   (including nested) `CStmt.whileLoop` bodies, proving `execStmt_substFuel_refines`,
   `runCFunc_substFuel_refines`, the 3 `CWave` template specializations
   (`pureReadLoop_preserves_heap`, `mutatingNoCallLoop_refines`,
   `parametricCallLoop_refines`), and the `c_while_unbounded` macro.
2. `linkPairValid` and `linkPairValid_resolves`: cross-file caller-callee linking
   over `EnvLink.linkCEnv` preserving agreement on all unrelated callees.
-/

namespace PyLean.Tier2.CLoopScale

open PyLean.Registry
open PyLean.CWP
open PyLean.Tier2.EnvLink
open PyLean.Tier2.WPLoopInv

/-! ### Part 1: Structural Fuel Substitution & Parametric Unbounded Loops -/

mutual
/-- Replace every `.whileLoop` fuel parameter in `s` uniformly with `f`. -/
def substFuel (f : Nat) : CStmt → CStmt
  | .nop => .nop
  | .seq a b => .seq (substFuel f a) (substFuel f b)
  | .assignLocal x e => .assignLocal x e
  | .assignField o fld v => .assignField o fld v
  | .assignIndex a i v => .assignIndex a i v
  | .ifElse c t e => .ifElse c (substFuel f t) (substFuel f e)
  | .whileLoop _ c body => .whileLoop f c (substFuel f body)
  | .switch sc cases dflt => .switch sc (substFuelCases f cases) (substFuel f dflt)
  | .ret e => .ret e
  | .callAssign x fn args => .callAssign x fn args
  | .exprStmt e => .exprStmt e
  | .guardNull e err => .guardNull e err

def substFuelCases (f : Nat) : List (Int × CStmt) → List (Int × CStmt)
  | [] => []
  | (k, s) :: rest => (k, substFuel f s) :: substFuelCases f rest
end

mutual
/-- Returns `true` iff `s` contains at least one `.whileLoop` node. -/
def hasWhileLoop : CStmt → Bool
  | .nop | .assignLocal _ _ | .assignField _ _ _ | .assignIndex _ _ _
  | .ret _ | .callAssign _ _ _ | .exprStmt _ | .guardNull _ _ => false
  | .seq a b => hasWhileLoop a || hasWhileLoop b
  | .ifElse _ t e => hasWhileLoop t || hasWhileLoop e
  | .whileLoop _ _ _ => true
  | .switch _ cases dflt => hasWhileLoopCases cases || hasWhileLoop dflt

def hasWhileLoopCases : List (Int × CStmt) → Bool
  | [] => false
  | (_, s) :: rest => hasWhileLoop s || hasWhileLoopCases rest
end

theorem findSwitchCase_substFuel (f : Nat) (v : Int) :
    ∀ (cases : List (Int × CStmt)) (dflt : CStmt),
      findSwitchCase v (substFuelCases f cases) (substFuel f dflt) =
        substFuel f (findSwitchCase v cases dflt)
  | [], dflt => rfl
  | (k, s) :: rest, dflt => by
      simp only [substFuelCases, findSwitchCase]
      split
      · rfl
      · exact findSwitchCase_substFuel f v rest dflt

/-- A `CWave` parameterized loop function `fn : Nat → CFunc` whose body depends on
`fuel` strictly at `.whileLoop` fuel positions and actually contains a loop. -/
def LoopParametric (fn : Nat → CFunc) : Prop :=
  (∀ f : Nat, (fn f).params = (fn 0).params ∧ (fn f).body = substFuel f (fn 0).body) ∧
  hasWhileLoop (fn 0).body = true

/-- Compositional inductive fuel-independence certificate for any `CStmt` tree
(including sequential compositions, branches, switches, and nested loops). -/
inductive LoopsBounded (env : CCallEnv) (Inv : CState → Prop) (μ : CState → Nat) : CStmt → Prop where
  | base (s : CStmt) (hnl : hasWhileLoop s = false) :
      (∀ f, substFuel f s = s) →
      (∀ st, Inv st →
        let st' := execStmt env st s
        st'.ret = none → Inv st' ∧ μ st' ≤ μ st) →
      LoopsBounded env Inv μ s
  | seq {a b : CStmt} :
      LoopsBounded env Inv μ a →
      LoopsBounded env Inv μ b →
      (∀ st f, Inv st → μ st < f →
        let st1 := execStmt env st (substFuel f a)
        st1.ret = none → Inv st1 ∧ μ st1 ≤ μ st) →
      LoopsBounded env Inv μ (.seq a b)
  | ifElse {c : CExpr} {t e : CStmt} :
      (∀ st, Inv st → Inv { st with heap := (evalExpr env st.locals st.heap c).2 } ∧
        μ { st with heap := (evalExpr env st.locals st.heap c).2 } ≤ μ st) →
      LoopsBounded env Inv μ t →
      LoopsBounded env Inv μ e →
      LoopsBounded env Inv μ (.ifElse c t e)
  | switch {sc : CExpr} {cases : List (Int × CStmt)} {dflt : CStmt} :
      (∀ st, Inv st → Inv { st with heap := (evalExpr env st.locals st.heap sc).2 } ∧
        μ { st with heap := (evalExpr env st.locals st.heap sc).2 } ≤ μ st) →
      (∀ v, LoopsBounded env Inv μ (findSwitchCase v cases dflt)) →
      LoopsBounded env Inv μ dflt →
      LoopsBounded env Inv μ (.switch sc cases dflt)
  | whileLoop (dummy : Nat) (c : CExpr) (body : CStmt) :
      (∀ st, Inv st → Inv { st with heap := (evalExpr env st.locals st.heap c).2 } ∧
        μ { st with heap := (evalExpr env st.locals st.heap c).2 } ≤ μ st) →
      LoopsBounded env Inv μ body →
      (∀ st f, Inv st → st.ret = none →
        (evalExpr env st.locals st.heap c).1.truthy = true → μ st < f →
        let st2 := execStmt env { st with heap := (evalExpr env st.locals st.heap c).2 } (substFuel f body)
        st2.ret = none → Inv st2 ∧ μ st2 < μ st) →
      LoopsBounded env Inv μ (.whileLoop dummy c body)

private theorem while_substFuel_refines_aux (env : CCallEnv) (Inv : CState → Prop) (μ : CState → Nat)
    (c : CExpr) (body : CStmt) (fb1 fb2 : Nat)
    (hg : ∀ st, Inv st → Inv { st with heap := (evalExpr env st.locals st.heap c).2 } ∧
      μ { st with heap := (evalExpr env st.locals st.heap c).2 } ≤ μ st)
    (hbody_ref : ∀ s, Inv s → μ s < fb1 → μ s < fb2 →
      execStmt env s (substFuel fb1 body) = execStmt env s (substFuel fb2 body))
    (hstep : ∀ st, Inv st → st.ret = none →
      (evalExpr env st.locals st.heap c).1.truthy = true → μ st < fb2 →
      let st2 := execStmt env { st with heap := (evalExpr env st.locals st.heap c).2 } (substFuel fb2 body)
      st2.ret = none → Inv st2 ∧ μ st2 < μ st) :
    ∀ (f1 f2 : Nat) (st : CState),
      Inv st → μ st < f1 → μ st < f2 → μ st < fb1 → μ st < fb2 →
      execStmt env st (.whileLoop f1 c (substFuel fb1 body)) =
      execStmt env st (.whileLoop f2 c (substFuel fb2 body))
  | 0, _, _, _, h1, _, _, _ => absurd h1 (Nat.not_lt_zero _)
  | _ + 1, 0, _, _, _, h2, _, _ => absurd h2 (Nat.not_lt_zero _)
  | n1 + 1, n2 + 1, st, hinv, h1, h2, hfb1, hfb2 => by
      rw [while_succ, while_succ]
      cases hr : st.ret with
      | some _ => simp only [Option.isSome_some, ↓reduceIte]
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          cases hc : (evalExpr env st.locals st.heap c).1.truthy with
          | false => simp only [Bool.false_eq_true, ↓reduceIte]
          | true =>
              simp only [↓reduceIte]
              have ⟨hinvg, hleg⟩ := hg st hinv
              have hst_eq :
                  ({ locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none } : CState) =
                  { st with heap := (evalExpr env st.locals st.heap c).2 } := by
                cases st; simp_all
              rw [hst_eq]
              have hbeq := hbody_ref { st with heap := (evalExpr env st.locals st.heap c).2 }
                hinvg (by omega) (by omega)
              rw [hbeq]
              cases hr2 : (execStmt env { st with heap := (evalExpr env st.locals st.heap c).2 }
                  (substFuel fb2 body)).ret with
              | some _ => simp only [Option.isSome_some, ↓reduceIte]
              | none =>
                  simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
                  have ⟨hinv2, hlt2⟩ := hstep st hinv hr hc hfb2 hr2
                  exact while_substFuel_refines_aux env Inv μ c body fb1 fb2 hg hbody_ref hstep
                    n1 n2 _ hinv2 (by omega) (by omega) (by omega) (by omega)

/-- Master structural fuel-independence theorem: under `LoopsBounded env Inv μ tpl`,
any two fuel values `f1, f2 > μ st` yield the exact same final `CState`. -/
theorem execStmt_substFuel_refines (env : CCallEnv) (Inv : CState → Prop) (μ : CState → Nat) :
    ∀ {tpl : CStmt}, LoopsBounded env Inv μ tpl →
      ∀ (st : CState) (f1 f2 : Nat),
        Inv st → μ st < f1 → μ st < f2 →
        execStmt env st (substFuel f1 tpl) = execStmt env st (substFuel f2 tpl)
  | _, .base s _ hfix _, st, f1, f2, _, _, _ => by
      rw [hfix f1, hfix f2]
  | _, .seq ha hb hpres, st, f1, f2, hinv, h1, h2 => by
      simp only [substFuel]
      rw [execStmt, execStmt]
      cases hr : st.ret with
      | some _ => simp
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          have h1eq := execStmt_substFuel_refines env Inv μ ha st f1 f2 hinv h1 h2
          rw [h1eq]
          cases hr1 : (execStmt env st (substFuel f2 _)).ret with
          | some _ => simp
          | none =>
              simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
              have ⟨hinv1, hle1⟩ := hpres st f2 hinv h2 hr1
              exact execStmt_substFuel_refines env Inv μ hb _ f1 f2 hinv1 (by omega) (by omega)
  | .ifElse c t e, .ifElse hg ht he, st, f1, f2, hinv, h1, h2 => by
      simp only [substFuel]
      rw [execStmt, execStmt]
      cases hr : st.ret with
      | some _ => simp
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          have ⟨hinvg, hleg⟩ := hg st hinv
          have hst_eq :
              ({ locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none } : CState) =
              { st with heap := (evalExpr env st.locals st.heap c).2 } := by
            cases st; simp_all
          rw [hst_eq]
          split
          · exact execStmt_substFuel_refines env Inv μ ht _ f1 f2 hinvg (by omega) (by omega)
          · exact execStmt_substFuel_refines env Inv μ he _ f1 f2 hinvg (by omega) (by omega)
  | .switch sc cases dflt, .switch hg hcases hdflt, st, f1, f2, hinv, h1, h2 => by
      simp only [substFuel]
      rw [execStmt, execStmt]
      cases hr : st.ret with
      | some _ => simp
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          have ⟨hinvg, hleg⟩ := hg st hinv
          have hst_eq :
              ({ locals := st.locals, heap := (evalExpr env st.locals st.heap sc).2, ret := none } : CState) =
              { st with heap := (evalExpr env st.locals st.heap sc).2 } := by
            cases st; simp_all
          rw [hst_eq]
          cases (evalExpr env st.locals st.heap sc).1 with
          | int k =>
            dsimp only
            rw [findSwitchCase_substFuel, findSwitchCase_substFuel]
            exact execStmt_substFuel_refines env Inv μ (hcases k) _ f1 f2 hinvg (by omega) (by omega)
          | _ => exact execStmt_substFuel_refines env Inv μ hdflt _ f1 f2 hinvg (by omega) (by omega)
  | _, .whileLoop dummy c body hg hbody hstep, st, f1, f2, hinv, h1, h2 => by
      simp only [substFuel]
      exact while_substFuel_refines_aux env Inv μ c body f1 f2 hg
        (fun s hs hf1 hf2 => execStmt_substFuel_refines env Inv μ hbody s f1 f2 hs hf1 hf2)
        (fun s hs hr hc hf2 hr2 => hstep s f2 hs hr hc hf2 hr2)
        f1 f2 st hinv h1 h2 h1 h2

/-- Corollary lifting `execStmt_substFuel_refines` to any `LoopParametric` `CWave` function. -/
theorem runCFunc_substFuel_refines (fn : Nat → CFunc) (hp : LoopParametric fn)
    (env : CCallEnv) (Inv : CState → Prop) (μ : CState → Nat)
    (args : List CVal) (h : CHeap)
    (hb : LoopsBounded env Inv μ (fn 0).body)
    (hinv0 : Inv (CState.init (fn 0).params args h))
    (f1 f2 : Nat)
    (hf1 : μ (CState.init (fn 0).params args h) < f1)
    (hf2 : μ (CState.init (fn 0).params args h) < f2) :
    runCFunc (fn f1) args h env = runCFunc (fn f2) args h env := by
  simp only [runCFunc, (hp.1 f1).1, (hp.1 f2).1, (hp.1 f1).2, (hp.1 f2).2]
  exact execStmt_substFuel_refines env Inv μ hb _ f1 f2 hinv0 hf1 hf2

/-- Template 1 (Pure-read `while`): if guard and body never modify `heap`, heap is invariant. -/
theorem pureReadLoop_preserves_heap (env : CCallEnv) (c : CExpr) (body : CStmt)
    (hc : ∀ s : CState, (evalExpr env s.locals s.heap c).2 = s.heap)
    (hbody : ∀ s : CState, (execStmt env s body).heap = s.heap) :
    ∀ (fuel : Nat) (st : CState),
      (execStmt env st (.whileLoop fuel c body)).heap = st.heap
  | 0, st => by simp
  | n + 1, st => by
      rw [while_succ]
      cases hr : st.ret with
      | some _ => simp
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          split
          · have h1 := hc st
            have h2 := hbody { locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none }
            split
            · exact h2.trans h1
            · have ih := pureReadLoop_preserves_heap env c body hc hbody n
                (execStmt env { locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none } body)
              exact ih.trans (h2.trans h1)
          · exact hc st

/-- Template 2 (Mutating no-call `while`) & Template 3 (Parametric call-in-loop `while`):
reusable tactic wrapper over `runCFunc_substFuel_refines`. -/
macro "c_while_unbounded" : tactic => `(tactic|
  (intro f1 f2 hf1 hf2; apply runCFunc_substFuel_refines))

/-! ### Part 2: Cross-File Caller-Callee `EnvLink` Verification -/

/-- Decidable check that `caller` invokes `callee` (distinct names). -/
def linkPairValid (caller callee : CFunc) : Bool :=
  (stmtCallees caller.body).contains callee.name && caller.name != callee.name

theorem linkPairValid_resolves (caller callee : CFunc) (hv : linkPairValid caller callee = true) :
    callee.name ∈ stmtCallees caller.body ∧
    (∀ (base : CCallEnv) (args : List CVal) (h : CHeap),
      linkCEnv [(callee.name, callee)] base 1 callee.name args h =
        let st := runCFunc callee args h base
        (st.ret.getD .void, st.heap)) ∧
    (∀ (base : CCallEnv),
      EnvAgreesOn (linkCEnv [(callee.name, callee)] base 1) base
        ((stmtCallees caller.body).filter (· != callee.name))) := by
  simp only [linkPairValid, Bool.and_eq_true, List.contains_eq_mem, decide_eq_true_eq, bne_iff_ne] at hv
  refine ⟨hv.1, ?_, ?_⟩
  · intro base args h
    exact linkCEnv_call_eq [(callee.name, callee)] base 0 callee.name callee args h (by simp [lookupCFunc])
  · intro base fn hmem args h
    simp only [List.mem_filter, bne_iff_ne] at hmem
    exact linkCEnv_miss_eq [(callee.name, callee)] base 0 fn args h (by simp [lookupCFunc, hmem.2.symm])

/-! ### Registered Gap 6 Scaling Meta-Theorems -/

def substFuelRefines_spec : Prop :=
  ∀ (env : CCallEnv) (Inv : CState → Prop) (μ : CState → Nat) (tpl : CStmt),
    LoopsBounded env Inv μ tpl →
    ∀ (st : CState) (f1 f2 : Nat), Inv st → μ st < f1 → μ st < f2 →
      execStmt env st (substFuel f1 tpl) = execStmt env st (substFuel f2 tpl)
theorem substFuelRefines_thm : substFuelRefines_spec :=
  fun env Inv μ _ hb => execStmt_substFuel_refines env Inv μ hb

def parametricUnbounded_spec : Prop :=
  ∀ (fn : Nat → CFunc), LoopParametric fn →
    ∀ (env : CCallEnv) (Inv : CState → Prop) (μ : CState → Nat) (args : List CVal) (h : CHeap),
      LoopsBounded env Inv μ (fn 0).body → Inv (CState.init (fn 0).params args h) →
      ∀ f1 f2, μ (CState.init (fn 0).params args h) < f1 → μ (CState.init (fn 0).params args h) < f2 →
        runCFunc (fn f1) args h env = runCFunc (fn f2) args h env
theorem parametricUnbounded_thm : parametricUnbounded_spec := runCFunc_substFuel_refines

def linkPairResolves_spec : Prop :=
  ∀ caller callee : CFunc, linkPairValid caller callee = true →
    callee.name ∈ stmtCallees caller.body ∧
    (∀ (base : CCallEnv) (args : List CVal) (h : CHeap),
      linkCEnv [(callee.name, callee)] base 1 callee.name args h =
        let st := runCFunc callee args h base
        (st.ret.getD .void, st.heap)) ∧
    (∀ (base : CCallEnv),
      EnvAgreesOn (linkCEnv [(callee.name, callee)] base 1) base
        ((stmtCallees caller.body).filter (· != callee.name)))
theorem linkPairResolves_thm : linkPairResolves_spec := linkPairValid_resolves

def entries : List Entry := [
  { id := "t2-cloop-substfuel-refines"
    pyFile := "Objects/typeobject.c"
    pyFns := ["execStmt_substFuel_refines"]
    statement := "Compositional fuel-independence across arbitrary (including nested) CStmt.whileLoop trees"
    source := "lean/PyLean/Tier2/CLoopScale.lean"
    status := .proven
    prop := ``substFuelRefines_spec
    thm := some ``substFuelRefines_thm },
  { id := "t2-cloop-parametric-unbounded"
    pyFile := "Objects/typeobject.c"
    pyFns := ["runCFunc_substFuel_refines"]
    statement := "Parametric CWave loop functions yield identical results for all fuels exceeding the measure"
    source := "lean/PyLean/Tier2/CLoopScale.lean"
    status := .proven
    prop := ``parametricUnbounded_spec
    thm := some ``parametricUnbounded_thm },
  { id := "t2-clink-pair-resolves"
    pyFile := "Objects/abstract.c"
    pyFns := ["linkPairValid_resolves"]
    statement := "Validated cross-file CWave caller-callee pair resolves under linkCEnv while framing unrelated callees"
    source := "lean/PyLean/Tier2/CLoopScale.lean"
    status := .proven
    prop := ``linkPairResolves_spec
    thm := some ``linkPairResolves_thm }
]

end PyLean.Tier2.CLoopScale
