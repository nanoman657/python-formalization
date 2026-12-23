import PyLean.Registry
import PyLean.Tier2.ByteMem

/-!
PyLean.Tier2.TransitionRefines — Unified Cutpoint Bisimulation & Symbolic Refinement Kernel.

Provides a single parameterized translation-validation kernel reused across:
  1. `LLVMO2Bisim.lean`: true semantic `CFunc ⊑ O2Func` refinement (acyclic AND cyclic loops)
  2. `X86Validator.lean`: `O2Func ⊑ x86-64` machine-code translation validation
  3. `Arm64Validator.lean`: `O2Func ⊑ ARM64` machine-code translation validation

Every proof depends only on `propext`, `Classical.choice`, and `Quot.sound` (zero `native_decide`,
`bv_decide`, `sorry`, `axiom`, `implemented_by`, or `@[extern]`).
-/

namespace PyLean.Tier2.TransitionRefines

open PyLean.Registry
open PyLean.Tier2.ByteMem

/-! ### 1. Deterministic Labeled Transition System & Cutpoint Simulation -/

structure DetLTS (State Obs : Type) where
  step : State → Option State
  observe : State → Option Obs

/-- Run a deterministic LTS for at most `fuel` steps, returning the first terminal observation. -/
def runDet {State Obs : Type} (lts : DetLTS State Obs) : Nat → State → Option Obs
  | 0, _ => none
  | fuel + 1, s =>
      match lts.observe s with
      | some v => some v
      | none =>
          match lts.step s with
          | some s' => runDet lts fuel s'
          | none => none

/-- Advance to the next cutpoint (or terminal state) within `k` steps. -/
def runToCut {State Obs : Type} (lts : DetLTS State Obs) (isCut : State → Bool) :
    Nat → State → Option (Sum State Obs)
  | 0, _ => none
  | fuel + 1, s =>
      match lts.observe s with
      | some v => some (.inr v)
      | none =>
          match lts.step s with
          | none => none
          | some s' =>
              if isCut s' then some (.inl s')
              else runToCut lts isCut fuel s'

/-- Monotonicity of `runDet` in fuel. -/
theorem runDet_mono {S Obs : Type} (lts : DetLTS S Obs) :
    ∀ a b s v, runDet lts a s = some v → a ≤ b → runDet lts b s = some v
  | 0, _, _, _, h, _ => by simp [runDet] at h
  | a + 1, b, s, v, h, hab => by
      cases b with
      | zero => omega
      | succ b' =>
          simp only [runDet] at h ⊢
          cases ho : lts.observe s with
          | some o => rw [ho] at h; exact h
          | none =>
              rw [ho] at h
              cases hs : lts.step s with
              | none => rw [hs] at h; exact h
              | some s' => rw [hs] at h; exact runDet_mono lts a b' s' v h (by omega)

/-- Soundness of `runToCut`: reaching a terminal observation implies `runDet`. -/
theorem runToCut_inr_implies_runDet {S Obs : Type} (lts : DetLTS S Obs) (isCut : S → Bool) :
    ∀ k s v, runToCut lts isCut k s = some (.inr v) →
      ∀ f, k ≤ f → runDet lts f s = some v
  | 0, _, _, h, _, _ => by simp [runToCut] at h
  | k + 1, s, v, h, f, hf => by
      cases f with
      | zero => omega
      | succ f' =>
          simp only [runToCut] at h
          simp only [runDet]
          cases hobs : lts.observe s with
          | some o =>
              rw [hobs] at h
              simpa using h
          | none =>
              rw [hobs] at h
              cases hst : lts.step s with
              | none => rw [hst] at h; simp at h
              | some s' =>
                  rw [hst] at h
                  by_cases hc : isCut s' = true
                  · simp [hc] at h
                  · simp [hc] at h
                    exact runToCut_inr_implies_runDet lts isCut k s' v h f' (by omega)

/-- Soundness of `runToCut`: reaching a next cutpoint composes cleanly with any tail run. -/
theorem runToCut_inl_compose {S Obs : Type} (lts : DetLTS S Obs) (isCut : S → Bool) :
    ∀ k s s', runToCut lts isCut k s = some (.inl s') →
      ∀ f v, runDet lts f s' = some v → runDet lts (k + f) s = some v
  | 0, _, _, h, _, _, _ => by simp [runToCut] at h
  | k + 1, s, s', h, f, v, htail => by
      simp only [runToCut] at h
      have heq : k + 1 + f = (k + f) + 1 := by omega
      rw [heq]
      simp only [runDet]
      cases hobs : lts.observe s with
      | some o => rw [hobs] at h; simp at h
      | none =>
          rw [hobs] at h
          cases hst : lts.step s with
          | none => rw [hst] at h; simp at h
          | some s1 =>
              rw [hst] at h
              by_cases hc : isCut s1 = true
              · simp [hc] at h
                subst h
                exact runDet_mono lts f (k + f) s1 v htail (Nat.le_add_left f k)
              · simp [hc] at h
                exact runToCut_inl_compose lts isCut k s1 s' h f v htail

/-- **Master Cutpoint Simulation Theorem:**
If `R` preserves observations and simulates every cutpoint segment `s →⁺ s'`, then any source
execution terminating at `v` in at most `n` cut-segments implies the target terminates at `v`
within `n * tgtK + 1` steps. Works uniformly for acyclic AND cyclic (looping) CFGs. -/
theorem cutpoint_loop_sound {S T Obs : Type}
    (src : DetLTS S Obs) (tgt : DetLTS T Obs)
    (srcCut : S → Bool) (tgtCut : T → Bool)
    (srcK tgtK : Nat) (R : S → T → Prop)
    (hobs : ∀ s t v, R s t → src.observe s = some v → tgt.observe t = some v)
    (hfin : ∀ s t v, R s t →
      runToCut src srcCut srcK s = some (.inr v) →
      runToCut tgt tgtCut tgtK t = some (.inr v))
    (hstep : ∀ s t s', R s t →
      runToCut src srcCut srcK s = some (.inl s') →
      ∃ t', runToCut tgt tgtCut tgtK t = some (.inl t') ∧ R s' t')
    (n : Nat) :
    ∀ s t v, R s t →
      (Nat.rec (motive := fun _ => S → Prop)
        (fun s0 => src.observe s0 = some v)
        (fun _ ih s0 =>
          src.observe s0 = some v ∨
          runToCut src srcCut srcK s0 = some (.inr v) ∨
          ∃ s1, runToCut src srcCut srcK s0 = some (.inl s1) ∧ ih s1)
        n s) →
      runDet tgt (n * tgtK + 1) t = some v := by
  induction n with
  | zero =>
      intro s t v hr h
      exact by simp [runDet, hobs s t v hr h]
  | succ n ih =>
      intro s t v hr h
      rcases h with ho | hterm | ⟨s1, hseg, hrest⟩
      · exact by simp [runDet, hobs s t v hr ho]
      · have hle : tgtK ≤ (n + 1) * tgtK + 1 := by
          have : tgtK ≤ (n + 1) * tgtK := by
            rw [Nat.succ_mul]
            exact Nat.le_add_left tgtK (n * tgtK)
          omega
        exact runToCut_inr_implies_runDet tgt tgtCut tgtK t v (hfin s t v hr hterm)
          ((n + 1) * tgtK + 1) hle
      · obtain ⟨t1, htseg, hr1⟩ := hstep s t s1 hr hseg
        have htail := ih s1 t1 v hr1 hrest
        have hcomp := runToCut_inl_compose tgt tgtCut tgtK t t1 htseg (n * tgtK + 1) v htail
        have heq : tgtK + (n * tgtK + 1) = (n + 1) * tgtK + 1 := by
          rw [Nat.succ_mul]
          omega
        rwa [heq] at hcomp

/-! ### 2. Decidable Symbolic Value DAG & Algebraic Normal-Form Checker -/

inductive SymBinOp where
  | add | sub | mul | and | or | xor | shl | lshr | ashr
  deriving Repr, DecidableEq, Inhabited

inductive SymCmpOp where
  | eq | ne | slt | sle | sgt | sge | ult | ule | ugt | uge
  deriving Repr, DecidableEq, Inhabited

/-- Symbolic 64-bit value expression supporting algebraic normalization across
`CFunc`, `LLVM-O2`, `x86-64`, and `ARM64` translation validation. -/
inductive SymExpr where
  | imm (v : BitVec 64)
  | var (id : Nat)
  | bin (op : SymBinOp) (l r : SymExpr)
  | cmp (op : SymCmpOp) (l r : SymExpr)
  | sel (c t f : SymExpr)
  | mask (e : SymExpr) (bits : Nat)
  | sext (e : SymExpr) (bits : Nat)
  | load64 (memId : Nat) (base : SymExpr) (off : Nat)
  | call (fn : String) (args : List SymExpr)
  deriving Repr, Inhabited

mutual
/-- Structural boolean equality on `SymExpr` (avoids needing derived `DecidableEq` on nested lists). -/
def symEq : SymExpr → SymExpr → Bool
  | .imm a, .imm b => a == b
  | .var a, .var b => a == b
  | .bin o1 l1 r1, .bin o2 l2 r2 => o1 == o2 && symEq l1 l2 && symEq r1 r2
  | .cmp o1 l1 r1, .cmp o2 l2 r2 => o1 == o2 && symEq l1 l2 && symEq r1 r2
  | .sel c1 t1 f1, .sel c2 t2 f2 => symEq c1 c2 && symEq t1 t2 && symEq f1 f2
  | .mask e1 b1, .mask e2 b2 => b1 == b2 && symEq e1 e2
  | .sext e1 b1, .sext e2 b2 => b1 == b2 && symEq e1 e2
  | .load64 m1 b1 o1, .load64 m2 b2 o2 => m1 == m2 && o1 == o2 && symEq b1 b2
  | .call f1 a1, .call f2 a2 => f1 == f2 && symListEq a1 a2
  | _, _ => false

def symListEq : List SymExpr → List SymExpr → Bool
  | [], [] => true
  | x :: xs, y :: ys => symEq x y && symListEq xs ys
  | _, _ => false
end

mutual
theorem symEq_eq : ∀ a b : SymExpr, symEq a b = true → a = b
  | .imm a, .imm b, h => by simpa [symEq] using h
  | .var a, .var b, h => by simpa [symEq] using h
  | .bin o1 l1 r1, .bin o2 l2 r2, h => by
      simp only [symEq, Bool.and_eq_true, beq_iff_eq] at h
      rw [h.1.1, symEq_eq l1 l2 h.1.2, symEq_eq r1 r2 h.2]
  | .cmp o1 l1 r1, .cmp o2 l2 r2, h => by
      simp only [symEq, Bool.and_eq_true, beq_iff_eq] at h
      rw [h.1.1, symEq_eq l1 l2 h.1.2, symEq_eq r1 r2 h.2]
  | .sel c1 t1 f1, .sel c2 t2 f2, h => by
      simp only [symEq, Bool.and_eq_true] at h
      rw [symEq_eq c1 c2 h.1.1, symEq_eq t1 t2 h.1.2, symEq_eq f1 f2 h.2]
  | .mask e1 b1, .mask e2 b2, h => by
      simp only [symEq, Bool.and_eq_true, beq_iff_eq] at h
      rw [h.1, symEq_eq e1 e2 h.2]
  | .sext e1 b1, .sext e2 b2, h => by
      simp only [symEq, Bool.and_eq_true, beq_iff_eq] at h
      rw [h.1, symEq_eq e1 e2 h.2]
  | .load64 m1 b1 o1, .load64 m2 b2 o2, h => by
      simp only [symEq, Bool.and_eq_true, beq_iff_eq] at h
      rw [h.1.1, h.1.2, symEq_eq b1 b2 h.2]
  | .call f1 a1, .call f2 a2, h => by
      simp only [symEq, Bool.and_eq_true, beq_iff_eq] at h
      rw [h.1, symListEq_eq a1 a2 h.2]
  | .imm _, .var _, h | .imm _, .bin .., h | .imm _, .cmp .., h | .imm _, .sel .., h
  | .imm _, .mask .., h | .imm _, .sext .., h | .imm _, .load64 .., h | .imm _, .call .., h
  | .var _, .imm _, h | .var _, .bin .., h | .var _, .cmp .., h | .var _, .sel .., h
  | .var _, .mask .., h | .var _, .sext .., h | .var _, .load64 .., h | .var _, .call .., h
  | .bin .., .imm _, h | .bin .., .var _, h | .bin .., .cmp .., h | .bin .., .sel .., h
  | .bin .., .mask .., h | .bin .., .sext .., h | .bin .., .load64 .., h | .bin .., .call .., h
  | .cmp .., .imm _, h | .cmp .., .var _, h | .cmp .., .bin .., h | .cmp .., .sel .., h
  | .cmp .., .mask .., h | .cmp .., .sext .., h | .cmp .., .load64 .., h | .cmp .., .call .., h
  | .sel .., .imm _, h | .sel .., .var _, h | .sel .., .bin .., h | .sel .., .cmp .., h
  | .sel .., .mask .., h | .sel .., .sext .., h | .sel .., .load64 .., h | .sel .., .call .., h
  | .mask .., .imm _, h | .mask .., .var _, h | .mask .., .bin .., h | .mask .., .cmp .., h
  | .mask .., .sel .., h | .mask .., .sext .., h | .mask .., .load64 .., h | .mask .., .call .., h
  | .sext .., .imm _, h | .sext .., .var _, h | .sext .., .bin .., h | .sext .., .cmp .., h
  | .sext .., .sel .., h | .sext .., .mask .., h | .sext .., .load64 .., h | .sext .., .call .., h
  | .load64 .., .imm _, h | .load64 .., .var _, h | .load64 .., .bin .., h | .load64 .., .cmp .., h
  | .load64 .., .sel .., h | .load64 .., .mask .., h | .load64 .., .sext .., h | .load64 .., .call .., h
  | .call .., .imm _, h | .call .., .var _, h | .call .., .bin .., h | .call .., .cmp .., h
  | .call .., .sel .., h | .call .., .mask .., h | .call .., .sext .., h | .call .., .load64 .., h => by
      simp [symEq] at h

theorem symListEq_eq : ∀ a b : List SymExpr, symListEq a b = true → a = b
  | [], [], _ => rfl
  | x :: xs, y :: ys, h => by
      simp only [symListEq, Bool.and_eq_true] at h
      rw [symEq_eq x y h.1, symListEq_eq xs ys h.2]
  | [], _ :: _, h | _ :: _, [], h => by simp [symListEq] at h
end

def evalSymBin : SymBinOp → BitVec 64 → BitVec 64 → BitVec 64
  | .add, a, b => a + b
  | .sub, a, b => a - b
  | .mul, a, b => a * b
  | .and, a, b => a &&& b
  | .or, a, b => a ||| b
  | .xor, a, b => a ^^^ b
  | .shl, a, b => a <<< (b.toNat % 64)
  | .lshr, a, b => a >>> (b.toNat % 64)
  | .ashr, a, b => a.sshiftRight (b.toNat % 64)

def evalSymCmp : SymCmpOp → BitVec 64 → BitVec 64 → BitVec 64
  | .eq, a, b => if a == b then 1 else 0
  | .ne, a, b => if a != b then 1 else 0
  | .slt, a, b => if a.slt b then 1 else 0
  | .sle, a, b => if a.sle b then 1 else 0
  | .sgt, a, b => if b.slt a then 1 else 0
  | .sge, a, b => if b.sle a then 1 else 0
  | .ult, a, b => if a.ult b then 1 else 0
  | .ule, a, b => if a.ule b then 1 else 0
  | .ugt, a, b => if b.ult a then 1 else 0
  | .uge, a, b => if b.ule a then 1 else 0

def symMaskBits (v : BitVec 64) (bits : Nat) : BitVec 64 :=
  if bits ≥ 64 then v else v &&& ((1#64 <<< bits) - 1#64)

def symSextBits (v : BitVec 64) (bits : Nat) : BitVec 64 :=
  if bits == 0 || bits ≥ 64 then v
  else
    let sign := (v >>> (bits - 1)) &&& 1#64
    let m := (1#64 <<< bits) - 1#64
    if sign == 1#64 then v ||| ~~~m else v &&& m

structure SymEnv where
  vars : Nat → BitVec 64
  load : Nat → BitVec 64 → Nat → BitVec 64
  call : String → List (BitVec 64) → BitVec 64

def evalSym (env : SymEnv) : SymExpr → BitVec 64
  | .imm v => v
  | .var i => env.vars i
  | .bin op l r => evalSymBin op (evalSym env l) (evalSym env r)
  | .cmp op l r => evalSymCmp op (evalSym env l) (evalSym env r)
  | .sel c t f => if evalSym env c != 0#64 then evalSym env t else evalSym env f
  | .mask e b => symMaskBits (evalSym env e) b
  | .sext e b => symSextBits (evalSym env e) b
  | .load64 mid base off => env.load mid (evalSym env base) off
  | .call fn args => env.call fn (args.map (evalSym env))

/-- Sound algebraic normalizer using helper smart constructors for clean proofs. -/
def mkAdd (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (a + b)
  | e, .imm 0#64 => e
  | .imm 0#64, e => e
  | l', r' => .bin .add l' r'

def mkSub (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (a - b)
  | e, .imm 0#64 => e
  | l', r' => if symEq l' r' then .imm 0#64 else .bin .sub l' r'

def mkMul (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (a * b)
  | _, .imm 0#64 => .imm 0#64
  | .imm 0#64, _ => .imm 0#64
  | e, .imm 1#64 => e
  | .imm 1#64, e => e
  | l', r' => .bin .mul l' r'

def mkAnd (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (a &&& b)
  | _, .imm 0#64 => .imm 0#64
  | .imm 0#64, _ => .imm 0#64
  | l', r' => if symEq l' r' then l' else .bin .and l' r'

def mkOr (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (a ||| b)
  | e, .imm 0#64 => e
  | .imm 0#64, e => e
  | l', r' => if symEq l' r' then l' else .bin .or l' r'

def mkXor (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (a ^^^ b)
  | e, .imm 0#64 => e
  | .imm 0#64, e => e
  | l', r' => if symEq l' r' then .imm 0#64 else .bin .xor l' r'

def mkShift (op : SymBinOp) (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (evalSymBin op a b)
  | e, .imm 0#64 => e
  | l', r' => .bin op l' r'

def normSym : SymExpr → SymExpr
  | .bin .add l r => mkAdd (normSym l) (normSym r)
  | .bin .sub l r => mkSub (normSym l) (normSym r)
  | .bin .mul l r => mkMul (normSym l) (normSym r)
  | .bin .and l r => mkAnd (normSym l) (normSym r)
  | .bin .or l r => mkOr (normSym l) (normSym r)
  | .bin .xor l r => mkXor (normSym l) (normSym r)
  | .bin .shl l r => mkShift .shl (normSym l) (normSym r)
  | .bin .lshr l r => mkShift .lshr (normSym l) (normSym r)
  | .bin .ashr l r => mkShift .ashr (normSym l) (normSym r)
  | .cmp op l r =>
      match normSym l, normSym r with
      | .imm a, .imm b => .imm (evalSymCmp op a b)
      | l', r' => .cmp op l' r'
  | .sel c t f =>
      match normSym c, normSym t, normSym f with
      | .imm cv, tv, fv => if cv != 0#64 then tv else fv
      | cv, tv, fv => if symEq tv fv then tv else .sel cv tv fv
  | .mask e b =>
      match normSym e with
      | .imm v => .imm (symMaskBits v b)
      | e' => if b ≥ 64 then e' else .mask e' b
  | .sext e b =>
      match normSym e with
      | .imm v => .imm (symSextBits v b)
      | e' => if b == 0 || b ≥ 64 then e' else .sext e' b
  | .load64 mid b off => .load64 mid (normSym b) off
  | .call fn args => .call fn (args.map normSym)
  | .imm v => .imm v
  | .var i => .var i

private theorem eval_mkAdd (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkAdd l r) = evalSym env l + evalSym env r := by
  unfold mkAdd
  split <;> simp_all [evalSym, evalSymBin]

private theorem eval_mkSub (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkSub l r) = evalSym env l - evalSym env r := by
  unfold mkSub
  split
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq, evalSym]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkMul (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkMul l r) = evalSym env l * evalSym env r := by
  unfold mkMul
  split <;> simp_all [evalSym, evalSymBin]

private theorem eval_mkAnd (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkAnd l r) = evalSym env l &&& evalSym env r := by
  unfold mkAnd
  split
  · simp [evalSym]
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkOr (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkOr l r) = evalSym env l ||| evalSym env r := by
  unfold mkOr
  split
  · simp [evalSym]
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkXor (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkXor l r) = evalSym env l ^^^ evalSym env r := by
  unfold mkXor
  split
  · simp [evalSym]
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq, evalSym]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkShift (env : SymEnv) (op : SymBinOp)
    (h0 : ∀ x, evalSymBin op x 0#64 = x) (l r : SymExpr) :
    evalSym env (mkShift op l r) = evalSymBin op (evalSym env l) (evalSym env r) := by
  unfold mkShift
  split
  · simp [evalSym]
  · simp only [evalSym]; exact (h0 _).symm
  · simp [evalSym]

theorem evalSym_normSym (env : SymEnv) : ∀ e : SymExpr, evalSym env (normSym e) = evalSym env e
  | .imm _ => by simp [normSym]
  | .var _ => by simp [normSym]
  | .bin op l r => by
      have ihl := evalSym_normSym env l
      have ihr := evalSym_normSym env r
      cases op
      · simpa [normSym, evalSym, evalSymBin, ihl, ihr] using eval_mkAdd env (normSym l) (normSym r)
      · simpa [normSym, evalSym, evalSymBin, ihl, ihr] using eval_mkSub env (normSym l) (normSym r)
      · simpa [normSym, evalSym, evalSymBin, ihl, ihr] using eval_mkMul env (normSym l) (normSym r)
      · simpa [normSym, evalSym, evalSymBin, ihl, ihr] using eval_mkAnd env (normSym l) (normSym r)
      · simpa [normSym, evalSym, evalSymBin, ihl, ihr] using eval_mkOr env (normSym l) (normSym r)
      · simpa [normSym, evalSym, evalSymBin, ihl, ihr] using eval_mkXor env (normSym l) (normSym r)
      · have h0 : ∀ x, evalSymBin .shl x 0#64 = x := by intro x; simp [evalSymBin]
        simpa [normSym, evalSym, ihl, ihr] using eval_mkShift env .shl h0 (normSym l) (normSym r)
      · have h0 : ∀ x, evalSymBin .lshr x 0#64 = x := by intro x; simp [evalSymBin]
        simpa [normSym, evalSym, ihl, ihr] using eval_mkShift env .lshr h0 (normSym l) (normSym r)
      · have h0 : ∀ x, evalSymBin .ashr x 0#64 = x := by intro x; simp [evalSymBin]
        simpa [normSym, evalSym, ihl, ihr] using eval_mkShift env .ashr h0 (normSym l) (normSym r)
  | .cmp op l r => by
      have ihl := evalSym_normSym env l
      have ihr := evalSym_normSym env r
      simp only [normSym, evalSym]
      rw [← ihl, ← ihr]
      cases normSym l <;> cases normSym r <;> simp [evalSym]
  | .sel c t f => by
      have ihc := evalSym_normSym env c
      have iht := evalSym_normSym env t
      have ihf := evalSym_normSym env f
      simp only [normSym, evalSym]
      rw [← ihc, ← iht, ← ihf]
      cases hc : normSym c with
      | imm cv =>
          simp only [evalSym]
          split <;> rfl
      | _ =>
          by_cases heq : symEq (normSym t) (normSym f) = true
          · simp only [heq, ↓reduceIte]
            rw [symEq_eq _ _ heq]
            split <;> rfl
          · simp [heq, evalSym]
  | .mask e b => by
      have ihe := evalSym_normSym env e
      simp only [normSym, evalSym]
      rw [← ihe]
      cases normSym e with
      | imm v => simp [evalSym]
      | _ =>
          by_cases hb : b ≥ 64
          · simp [hb, symMaskBits]
          · simp [hb, evalSym]
  | .sext e b => by
      have ihe := evalSym_normSym env e
      simp only [normSym, evalSym]
      rw [← ihe]
      cases normSym e with
      | imm v => simp [evalSym]
      | _ =>
          by_cases hb : (b == 0 || b ≥ 64) = true
          · simp [hb, symSextBits]
          · simp [hb, evalSym]
  | .load64 mid b off => by
      simp [normSym, evalSym, evalSym_normSym env b]
  | .call fn args => by
      simp only [normSym, evalSym, List.map_map]
      congr 1
      apply List.map_congr_left
      intro a _
      exact evalSym_normSym env a

/-- Decidable symbolic equivalence check (`symEq (normSym a) (normSym b)`). -/
def symEquiv (a b : SymExpr) : Bool := symEq (normSym a) (normSym b)

theorem symEquiv_sound (a b : SymExpr) (h : symEquiv a b = true) :
    ∀ env : SymEnv, evalSym env a = evalSym env b := by
  intro env
  have heq : normSym a = normSym b := symEq_eq _ _ h
  rw [← evalSym_normSym env a, heq, evalSym_normSym env b]

/-! ### 3. Registered Core Entries -/

def cutpoint_loop_sound_spec : Prop :=
  ∀ {S T Obs : Type} (src : DetLTS S Obs) (tgt : DetLTS T Obs)
    (srcCut : S → Bool) (tgtCut : T → Bool) (srcK tgtK : Nat) (R : S → T → Prop),
    (∀ s t v, R s t → src.observe s = some v → tgt.observe t = some v) →
    (∀ s t v, R s t → runToCut src srcCut srcK s = some (.inr v) →
      runToCut tgt tgtCut tgtK t = some (.inr v)) →
    (∀ s t s', R s t → runToCut src srcCut srcK s = some (.inl s') →
      ∃ t', runToCut tgt tgtCut tgtK t = some (.inl t') ∧ R s' t') →
    ∀ (n : Nat) s t v, R s t →
      (Nat.rec (motive := fun _ => S → Prop)
        (fun s0 => src.observe s0 = some v)
        (fun _ ih s0 =>
          src.observe s0 = some v ∨
          runToCut src srcCut srcK s0 = some (.inr v) ∨
          ∃ s1, runToCut src srcCut srcK s0 = some (.inl s1) ∧ ih s1)
        n s) →
      runDet tgt (n * tgtK + 1) t = some v

theorem cutpoint_loop_sound_thm : cutpoint_loop_sound_spec :=
  fun src tgt sc tc sk tk R ho hf hs n s t v hr h =>
    cutpoint_loop_sound src tgt sc tc sk tk R ho hf hs n s t v hr h

def symEquiv_sound_spec : Prop :=
  ∀ (a b : SymExpr), symEquiv a b = true → ∀ env : SymEnv, evalSym env a = evalSym env b

theorem symEquiv_sound_thm : symEquiv_sound_spec := symEquiv_sound

def entries : List Entry := [
  { id := "tier2-cutpoint-loop-sound"
    pyFile := "lean/PyLean/Tier2/TransitionRefines.lean"
    pyFns := ["cutpoint_loop_sound"]
    statement := "Unified cutpoint bisimulation theorem: positive cut-segment simulation preserves terminal observations across acyclic and cyclic CFGs."
    source := "Scope 2/3 unified translation-validation kernel"
    status := .proven, prop := ``cutpoint_loop_sound_spec, thm := some ``cutpoint_loop_sound_thm },
  { id := "tier2-sym-equiv-sound"
    pyFile := "lean/PyLean/Tier2/TransitionRefines.lean"
    pyFns := ["normSym", "symEquiv"]
    statement := "Decidable symbolic algebraic normalizer preserves evaluation under every BitVec64 memory/call environment."
    source := "Scope 2/3 unified translation-validation kernel"
    status := .proven, prop := ``symEquiv_sound_spec, thm := some ``symEquiv_sound_thm }
]

end PyLean.Tier2.TransitionRefines
