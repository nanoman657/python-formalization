import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics

/-!
PyLean.Tier2.WPLoopInv — Gap 6 Part B (Unbounded Loop Invariant & Combinators).

Replaces fuel-truncated `CStmt.whileLoop` proofs with unbounded, fuel-independent
termination & postcondition theorems via `while_inv_measure`, `while_refines_spec`,
and 6 reusable CPython loop combinators (`fold`, `find`, `map`, `all`,
`chain_scan`, `cstr_scan`).
-/

namespace PyLean.Tier2.WPLoopInv

open PyLean.Registry
open PyLean.CWP

@[simp] theorem while_zero (env : CCallEnv) (st : CState) (c : CExpr) (body : CStmt) :
    execStmt env st (.whileLoop 0 c body) = st := by
  simp [execStmt]

theorem while_succ (env : CCallEnv) (n : Nat) (st : CState) (c : CExpr) (body : CStmt) :
    execStmt env st (.whileLoop (n + 1) c body) =
      if st.ret.isSome then st
      else
        let (cv, h1) := evalExpr env st.locals st.heap c
        if cv.truthy then
          let st2 := execStmt env { st with heap := h1 } body
          if st2.ret.isSome then st2 else execStmt env st2 (.whileLoop n c body)
        else { st with heap := h1 } := by
  simp [execStmt]

/-! ### Core Invariant + Measure & Fuel-Independence Theorems -/

/-- Master unbounded `while` rule: if `Inv` holds initially, every continuing
iteration preserves `Inv` while strictly decreasing `μ`, and every exit
(early return or falsy guard) satisfies `Post`, then `Post` holds for all
`fuel > μ st0` (guaranteed no fuel exhaustion). -/
theorem while_inv_measure (env : CCallEnv) (c : CExpr) (body : CStmt)
    (Inv Post : CState → Prop) (μ : CState → Nat) :
    ∀ (fuel : Nat) (st : CState),
      Inv st →
      μ st < fuel →
      (∀ s : CState, Inv s → s.ret.isSome → Post s) →
      (∀ s : CState, Inv s → s.ret = none →
        (evalExpr env s.locals s.heap c).1.truthy = false →
        Post { s with heap := (evalExpr env s.locals s.heap c).2 }) →
      (∀ s : CState, Inv s → s.ret = none →
        (evalExpr env s.locals s.heap c).1.truthy = true →
        let s1 := { s with heap := (evalExpr env s.locals s.heap c).2 }
        let s2 := execStmt env s1 body
        (s2.ret.isSome → Post s2) ∧
        (s2.ret = none → Inv s2 ∧ μ s2 < μ s)) →
      Post (execStmt env st (.whileLoop fuel c body)) := by
  intro fuel
  induction fuel with
  | zero =>
      intro st _ hlt
      exact absurd hlt (Nat.not_lt_zero _)
  | succ n ih =>
      intro st hinv hlt hret hexit hstep
      rw [while_succ]
      cases hr : st.ret with
      | some v =>
          simp only [Option.isSome_some, ↓reduceIte]
          exact hret st hinv (by simp [hr])
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          cases hc : (evalExpr env st.locals st.heap c).1.truthy with
          | false =>
              simp only [Bool.false_eq_true, ↓reduceIte]
              simpa [hr] using hexit st hinv hr hc
          | true =>
              simp only [↓reduceIte]
              have hs := hstep st hinv hr hc
              dsimp only at hs
              have hst_eq :
                  ({ locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none } : CState) =
                  { st with heap := (evalExpr env st.locals st.heap c).2 } := by
                cases st; simp_all
              rw [hst_eq]
              generalize hdef : execStmt env { st with heap := (evalExpr env st.locals st.heap c).2 } body = s2 at hs ⊢
              cases hr2 : s2.ret with
              | some v2 =>
                  simp only [Option.isSome_some, ↓reduceIte]
                  exact hs.1 (by simp [hr2])
              | none =>
                  simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
                  have ⟨hinv2, hdec⟩ := hs.2 hr2
                  exact ih s2 hinv2 (by omega) hret hexit hstep

/-- Fuel-independence / refinement: once fuel exceeds `μ st0`, ANY two fuel
values produce the exact same final `CState`. -/
theorem while_refines_spec (env : CCallEnv) (c : CExpr) (body : CStmt)
    (Inv : CState → Prop) (μ : CState → Nat) :
    ∀ (f1 f2 : Nat) (st : CState),
      Inv st →
      μ st < f1 →
      μ st < f2 →
      (∀ s : CState, Inv s → s.ret = none →
        (evalExpr env s.locals s.heap c).1.truthy = true →
        let s2 := execStmt env { s with heap := (evalExpr env s.locals s.heap c).2 } body
        s2.ret = none → Inv s2 ∧ μ s2 < μ s) →
      execStmt env st (.whileLoop f1 c body) = execStmt env st (.whileLoop f2 c body) := by
  intro f1
  induction f1 with
  | zero =>
      intro _ _ _ h1
      exact absurd h1 (Nat.not_lt_zero _)
  | succ n1 ih =>
      intro f2 st hinv h1 h2 hstep
      cases f2 with
      | zero => exact absurd h2 (Nat.not_lt_zero _)
      | succ n2 =>
          rw [while_succ, while_succ]
          cases hr : st.ret with
          | some _ => simp only [Option.isSome_some, ↓reduceIte]
          | none =>
              simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
              cases hc : (evalExpr env st.locals st.heap c).1.truthy with
              | false => simp only [Bool.false_eq_true, ↓reduceIte]
              | true =>
                  simp only [↓reduceIte]
                  have hsr := hstep st hinv hr hc
                  dsimp only at hsr
                  cases hr2 : (execStmt env { locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none } body).ret with
                  | some _ => simp only [Option.isSome_some, ↓reduceIte]
                  | none =>
                      simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
                      have hsr' : execStmt env { st with heap := (evalExpr env st.locals st.heap c).2 } body =
                          execStmt env { locals := st.locals, heap := (evalExpr env st.locals st.heap c).2, ret := none } body := by
                        cases st; simp_all
                      rw [← hsr'] at hr2
                      have ⟨hinv2, hdec⟩ := hsr hr2
                      rw [hsr'] at hinv2 hdec
                      exact ih n2 _ hinv2 (by omega) (by omega) hstep

/-! ### Reusable Unbounded Loop Combinators (6 CPython Patterns) -/

/-- Pure array fold over `CHeap.arr o`. -/
def foldArr (f : CVal → CVal → CVal) (o : Nat) (h : CHeap) (init : CVal) (start count : Nat) : CVal :=
  match count with
  | 0 => init
  | k + 1 => foldArr f o h (f init (h.arr o start)) (start + 1) k

/-- 1. `while_fold_arr`: exact unbounded accumulator fold over `arr[o, k0..n)`. -/
theorem while_fold_arr (env : CCallEnv) (c : CExpr) (body : CStmt)
    (f : CVal → CVal → CVal) (o : Nat) (iVar accVar : String) (n : Int) (st0 : CState)
    (k0 : Nat) (a0 : CVal) (h0 : CHeap)
    (hret0 : st0.ret = none)
    (hi0 : st0.locals iVar = .int k0)
    (ha0 : st0.locals accVar = a0)
    (hh0 : st0.heap = h0)
    (hk0 : (k0 : Int) ≤ n)
    (hc : ∀ s : CState,
      s.locals iVar = .int (s.locals iVar |>.asInt?.getD 0) →
      (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy =
        decide ((s.locals iVar |>.asInt?.getD 0) < n))
    (hstep : ∀ (k : Nat) (a : CVal) (s : CState),
      s.ret = none → (k : Int) < n →
      s.locals iVar = .int k → s.locals accVar = a → s.heap = h0 →
      let s' := execStmt env s body
      s'.ret = none ∧ s'.locals iVar = .int (k + 1) ∧
      s'.locals accVar = f a (h0.arr o k) ∧ s'.heap = h0) :
    ∀ fuel : Nat, (n - k0).toNat < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.ret = none ∧
      sfin.locals iVar = .int n ∧
      sfin.locals accVar = foldArr f o h0 a0 k0 (n - k0).toNat ∧
      sfin.heap = h0 := by
  let Inv : CState → Prop := fun s =>
    ∃ k : Nat, s.ret = none ∧ s.locals iVar = .int k ∧ (k : Int) ≤ n ∧
      s.heap = h0 ∧
      foldArr f o h0 (s.locals accVar) k (n - k).toNat = foldArr f o h0 a0 k0 (n - k0).toNat
  let Post : CState → Prop := fun s =>
    s.ret = none ∧ s.locals iVar = .int n ∧
    s.locals accVar = foldArr f o h0 a0 k0 (n - k0).toNat ∧ s.heap = h0
  let μ : CState → Nat := fun s => (n - (s.locals iVar |>.asInt?.getD 0)).toNat
  intro fuel hfuel
  apply while_inv_measure env c body Inv Post μ fuel st0
  · exact ⟨k0, hret0, hi0, hk0, hh0, by rw [ha0]⟩
  · simpa [μ, hi0, CVal.asInt?] using hfuel
  · intro s ⟨_, hr, _, _, _, _⟩ hsome
    rw [hr] at hsome; cases hsome
  · intro s ⟨k, hr, hi, hle, hh, hfold⟩ _ hfalse
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at hfalse
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_false_iff_not, Int.not_lt] at hfalse
    have hk_eq : (k : Int) = n := by omega
    have hdiff : (n - (k : Int)).toNat = 0 := by omega
    simp only [hdiff, foldArr] at hfold
    exact ⟨hr, by rw [hi, hk_eq], hfold, by rw [hch, hh]⟩
  · intro s ⟨k, hr, hi, hle, hh, hfold⟩ _ htrue
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at htrue
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_true_eq] at htrue
    have hst := hstep k (s.locals accVar) { s with heap := (evalExpr env s.locals s.heap c).2 }
      hr htrue hi rfl (by rw [hch, hh])
    dsimp only at hst
    rcases hst with ⟨hr', hi', ha', hh'⟩
    refine ⟨(fun hs => by rw [hr'] at hs; cases hs), (fun _ => ?_)⟩
    have hdiff : (n - (k : Int)).toNat = (n - ((k + 1 : Nat) : Int)).toNat + 1 := by omega
    have hfold' : foldArr f o h0 (f (s.locals accVar) (h0.arr o k)) (k + 1) (n - ((k + 1 : Nat) : Int)).toNat =
        foldArr f o h0 a0 k0 (n - k0).toNat := by
      rw [hdiff, foldArr] at hfold
      exact hfold
    refine ⟨⟨k + 1, hr', by simpa using hi', by omega, hh', by rwa [ha']⟩, ?_⟩
    simp only [μ, hi, hi', CVal.asInt?, Option.getD_some]
    omega

/-- 2. `while_find_arr`: exact first-match index or fallthrough at `n`. -/
theorem while_find_arr (env : CCallEnv) (c : CExpr) (body : CStmt)
    (pred : CVal → Bool) (o : Nat) (iVar : String) (n : Int) (st0 : CState)
    (k0 : Nat) (h0 : CHeap)
    (hret0 : st0.ret = none) (hi0 : st0.locals iVar = .int k0)
    (hh0 : st0.heap = h0) (hk0 : (k0 : Int) ≤ n)
    (hc : ∀ s : CState,
      s.locals iVar = .int (s.locals iVar |>.asInt?.getD 0) →
      (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy =
        decide ((s.locals iVar |>.asInt?.getD 0) < n))
    (hstep : ∀ (k : Nat) (s : CState),
      s.ret = none → (k : Int) < n → s.locals iVar = .int k → s.heap = h0 →
      let s' := execStmt env s body
      (pred (h0.arr o k) = true → s'.ret = some (.int k) ∧ s'.heap = h0) ∧
      (pred (h0.arr o k) = false → s'.ret = none ∧ s'.locals iVar = .int (k + 1) ∧ s'.heap = h0)) :
    ∀ fuel : Nat, (n - k0).toNat < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.heap = h0 ∧
      ((∃ k : Nat, k0 ≤ k ∧ (k : Int) < n ∧ pred (h0.arr o k) = true ∧
          (∀ j : Nat, k0 ≤ j → j < k → pred (h0.arr o j) = false) ∧
          sfin.ret = some (.int k)) ∨
       (sfin.ret = none ∧ sfin.locals iVar = .int n ∧
          ∀ j : Nat, k0 ≤ j → (j : Int) < n → pred (h0.arr o j) = false)) := by
  let Inv : CState → Prop := fun s =>
    ∃ k : Nat, s.ret = none ∧ s.locals iVar = .int k ∧ k0 ≤ k ∧ (k : Int) ≤ n ∧
      s.heap = h0 ∧ (∀ j : Nat, k0 ≤ j → j < k → pred (h0.arr o j) = false)
  let Post : CState → Prop := fun s =>
    s.heap = h0 ∧
    ((∃ k : Nat, k0 ≤ k ∧ (k : Int) < n ∧ pred (h0.arr o k) = true ∧
        (∀ j : Nat, k0 ≤ j → j < k → pred (h0.arr o j) = false) ∧
        s.ret = some (.int k)) ∨
     (s.ret = none ∧ s.locals iVar = .int n ∧
        ∀ j : Nat, k0 ≤ j → (j : Int) < n → pred (h0.arr o j) = false))
  let μ : CState → Nat := fun s => (n - (s.locals iVar |>.asInt?.getD 0)).toNat
  intro fuel hfuel
  apply while_inv_measure env c body Inv Post μ fuel st0
  · exact ⟨k0, hret0, hi0, Nat.le_refl _, hk0, hh0, fun _ h1 h2 => by omega⟩
  · simpa [μ, hi0, CVal.asInt?] using hfuel
  · intro s ⟨_, hr, _⟩ hsome; rw [hr] at hsome; cases hsome
  · intro s ⟨k, hr, hi, _, hle, hh, hall⟩ _ hfalse
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at hfalse
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_false_iff_not, Int.not_lt] at hfalse
    have hk_eq : (k : Int) = n := by omega
    exact ⟨by rw [hch, hh], Or.inr ⟨hr, by rw [hi, hk_eq], fun j hj1 hj2 => hall j hj1 (by omega)⟩⟩
  · intro s ⟨k, hr, hi, hk1, hle, hh, hall⟩ _ htrue
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at htrue
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_true_eq] at htrue
    have hs := hstep k { s with heap := (evalExpr env s.locals s.heap c).2 } hr htrue hi (by rw [hch, hh])
    dsimp only at hs
    cases hp : pred (h0.arr o k) with
    | true =>
        have ⟨hret', hh'⟩ := hs.1 hp
        refine ⟨(fun _ => ⟨hh', Or.inl ⟨k, hk1, htrue, hp, hall, hret'⟩⟩),
                (fun hn => by rw [hret'] at hn; cases hn)⟩
    | false =>
        have ⟨hr', hi', hh'⟩ := hs.2 hp
        refine ⟨(fun hs' => by rw [hr'] at hs'; cases hs'), (fun _ => ?_)⟩
        refine ⟨⟨k + 1, hr', by simpa using hi', by omega, by omega, hh', fun j hj1 hj2 => ?_⟩, ?_⟩
        · by_cases hjk : j = k
          · subst hjk; exact hp
          · exact hall j hj1 (by omega)
        · simp only [μ, hi, hi', CVal.asInt?, Option.getD_some]; omega

/-- 3. `while_map_arr`: pointwise transformation `dst[k] = f(src[k])` preserving frames. -/
theorem while_map_arr (env : CCallEnv) (c : CExpr) (body : CStmt)
    (f : CVal → CVal) (src dst : Nat) (iVar : String) (n : Int) (st0 : CState)
    (k0 : Nat) (h0 : CHeap)
    (hret0 : st0.ret = none) (hi0 : st0.locals iVar = .int k0)
    (hh0 : st0.heap = h0) (hk0 : (k0 : Int) ≤ n)
    (hc : ∀ s : CState,
      s.locals iVar = .int (s.locals iVar |>.asInt?.getD 0) →
      (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy =
        decide ((s.locals iVar |>.asInt?.getD 0) < n))
    (hstep : ∀ (k : Nat) (s : CState),
      s.ret = none → (k : Int) < n → s.locals iVar = .int k →
      let s' := execStmt env s body
      s'.ret = none ∧ s'.locals iVar = .int (k + 1) ∧
      s'.heap = s.heap.setArr dst k (f (s.heap.arr src k)))
    (hdisj : src ≠ dst) :
    ∀ fuel : Nat, (n - k0).toNat < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.ret = none ∧ sfin.locals iVar = .int n ∧
      (∀ j : Int, (k0 : Int) ≤ j → j < n → sfin.heap.arr dst j = f (h0.arr src j)) ∧
      (∀ o j, (o ≠ dst ∨ j < (k0 : Int) ∨ n ≤ j) → sfin.heap.arr o j = h0.arr o j) := by
  let Inv : CState → Prop := fun s =>
    ∃ k : Nat, s.ret = none ∧ s.locals iVar = .int k ∧ k0 ≤ k ∧ (k : Int) ≤ n ∧
      (∀ j : Int, (k0 : Int) ≤ j → j < (k : Int) → s.heap.arr dst j = f (h0.arr src j)) ∧
      (∀ o j, (o ≠ dst ∨ j < (k0 : Int) ∨ (k : Int) ≤ j) → s.heap.arr o j = h0.arr o j)
  let Post : CState → Prop := fun s =>
    s.ret = none ∧ s.locals iVar = .int n ∧
    (∀ j : Int, (k0 : Int) ≤ j → j < n → s.heap.arr dst j = f (h0.arr src j)) ∧
    (∀ o j, (o ≠ dst ∨ j < (k0 : Int) ∨ n ≤ j) → s.heap.arr o j = h0.arr o j)
  let μ : CState → Nat := fun s => (n - (s.locals iVar |>.asInt?.getD 0)).toNat
  intro fuel hfuel
  apply while_inv_measure env c body Inv Post μ fuel st0
  · exact ⟨k0, hret0, hi0, Nat.le_refl _, hk0, fun _ h1 h2 => by omega, fun _ _ _ => by rw [hh0]⟩
  · simpa [μ, hi0, CVal.asInt?] using hfuel
  · intro s ⟨_, hr, _⟩ hsome; rw [hr] at hsome; cases hsome
  · intro s ⟨k, hr, hi, _, hle, hmap, hfrm⟩ _ hfalse
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at hfalse
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_false_iff_not, Int.not_lt] at hfalse
    have hk_eq : (k : Int) = n := by omega
    refine ⟨hr, by rw [hi, hk_eq], ?_, ?_⟩
    · intro j hj1 hj2; rw [hch]; exact hmap j hj1 (by omega)
    · intro o j hoj; rw [hch]; exact hfrm o j (by rcases hoj with h | h | h <;> omega)
  · intro s ⟨k, hr, hi, hk1, hle, hmap, hfrm⟩ _ htrue
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at htrue
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_true_eq] at htrue
    have hs := hstep k { s with heap := (evalExpr env s.locals s.heap c).2 } hr htrue hi
    dsimp only at hs
    rcases hs with ⟨hr', hi', hh'⟩
    refine ⟨(fun hs' => by rw [hr'] at hs'; cases hs'), (fun _ => ?_)⟩
    refine ⟨⟨k + 1, hr', by simpa using hi', by omega, by omega, ?_, ?_⟩, ?_⟩
    · intro j hj1 hj2
      rw [hh']
      simp only [CHeap.setArr]
      by_cases hj : j = (k : Int)
      · subst hj
        simp only [true_and, ↓reduceIte, hch]
        exact congrArg f (hfrm src (k : Int) (Or.inl hdisj))
      · rw [if_neg (fun ⟨_, h⟩ => hj h), hch]
        exact hmap j hj1 (by omega)
    · intro o j hoj
      rw [hh']
      simp only [CHeap.setArr]
      have hne_oj : ¬(o = dst ∧ j = (k : Int)) := by
        intro ⟨ho, hj⟩
        rcases hoj with h | h | h <;> omega
      rw [if_neg hne_oj, hch]
      exact hfrm o j (by rcases hoj with h | h | h <;> omega)
    · simp only [μ, hi, hi', CVal.asInt?, Option.getD_some]; omega

/-- 4. `while_all_arr`: universal predicate check over `arr[o, k0..n)` returning `failVal` on failure. -/
theorem while_all_arr (env : CCallEnv) (c : CExpr) (body : CStmt)
    (pred : CVal → Bool) (o : Nat) (iVar : String) (n : Int) (st0 : CState)
    (k0 : Nat) (h0 : CHeap) (failVal : CVal)
    (hret0 : st0.ret = none) (hi0 : st0.locals iVar = .int k0)
    (hh0 : st0.heap = h0) (hk0 : (k0 : Int) ≤ n)
    (hc : ∀ s : CState,
      s.locals iVar = .int (s.locals iVar |>.asInt?.getD 0) →
      (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy =
        decide ((s.locals iVar |>.asInt?.getD 0) < n))
    (hstep : ∀ (k : Nat) (s : CState),
      s.ret = none → (k : Int) < n → s.locals iVar = .int k → s.heap = h0 →
      let s' := execStmt env s body
      (pred (h0.arr o k) = false → s'.ret = some failVal ∧ s'.heap = h0) ∧
      (pred (h0.arr o k) = true → s'.ret = none ∧ s'.locals iVar = .int (k + 1) ∧ s'.heap = h0)) :
    ∀ fuel : Nat, (n - k0).toNat < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.heap = h0 ∧
      ((sfin.ret = none ∧ sfin.locals iVar = .int n ∧
          ∀ j : Nat, k0 ≤ j → (j : Int) < n → pred (h0.arr o j) = true) ∨
       (sfin.ret = some failVal ∧ ∃ k : Nat, k0 ≤ k ∧ (k : Int) < n ∧ pred (h0.arr o k) = false)) := by
  let Inv : CState → Prop := fun s =>
    ∃ k : Nat, s.ret = none ∧ s.locals iVar = .int k ∧ k0 ≤ k ∧ (k : Int) ≤ n ∧
      s.heap = h0 ∧ (∀ j : Nat, k0 ≤ j → j < k → pred (h0.arr o j) = true)
  let Post : CState → Prop := fun s =>
    s.heap = h0 ∧
    ((s.ret = none ∧ s.locals iVar = .int n ∧
        ∀ j : Nat, k0 ≤ j → (j : Int) < n → pred (h0.arr o j) = true) ∨
     (s.ret = some failVal ∧ ∃ k : Nat, k0 ≤ k ∧ (k : Int) < n ∧ pred (h0.arr o k) = false))
  let μ : CState → Nat := fun s => (n - (s.locals iVar |>.asInt?.getD 0)).toNat
  intro fuel hfuel
  apply while_inv_measure env c body Inv Post μ fuel st0
  · exact ⟨k0, hret0, hi0, Nat.le_refl _, hk0, hh0, fun _ h1 h2 => by omega⟩
  · simpa [μ, hi0, CVal.asInt?] using hfuel
  · intro s ⟨_, hr, _⟩ hsome; rw [hr] at hsome; cases hsome
  · intro s ⟨k, hr, hi, _, hle, hh, hall⟩ _ hfalse
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at hfalse
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_false_iff_not, Int.not_lt] at hfalse
    have hk_eq : (k : Int) = n := by omega
    exact ⟨by rw [hch, hh], Or.inl ⟨hr, by rw [hi, hk_eq], fun j hj1 hj2 => hall j hj1 (by omega)⟩⟩
  · intro s ⟨k, hr, hi, hk1, hle, hh, hall⟩ _ htrue
    have ⟨hch, hcv⟩ := hc s (by simp [hi, CVal.asInt?])
    rw [hcv] at htrue
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_true_eq] at htrue
    have hs := hstep k { s with heap := (evalExpr env s.locals s.heap c).2 } hr htrue hi (by rw [hch, hh])
    dsimp only at hs
    cases hp : pred (h0.arr o k) with
    | false =>
        have ⟨hret', hh'⟩ := hs.1 hp
        refine ⟨(fun _ => ⟨hh', Or.inr ⟨hret', k, hk1, htrue, hp⟩⟩),
                (fun hn => by rw [hret'] at hn; cases hn)⟩
    | true =>
        have ⟨hr', hi', hh'⟩ := hs.2 hp
        refine ⟨(fun hs' => by rw [hr'] at hs'; cases hs'), (fun _ => ?_)⟩
        refine ⟨⟨k + 1, hr', by simpa using hi', by omega, by omega, hh', fun j hj1 hj2 => ?_⟩, ?_⟩
        · by_cases hjk : j = k
          · subst hjk; exact hp
          · exact hall j hj1 (by omega)
        · simp only [μ, hi, hi', CVal.asInt?, Option.getD_some]; omega

/-- Finite pointer-chain reachability relation (`cur -> nextField -> ... -> target`). -/
inductive ChainReaches (h : CHeap) (nextField : String) : Nat → CVal → CVal → Prop where
  | refl (steps : Nat) (x : CVal) : ChainReaches h nextField steps x x
  | step (steps : Nat) (o : Nat) (target : CVal) :
      ChainReaches h nextField steps (h.fields o nextField) target →
      ChainReaches h nextField (steps + 1) (.ptr o) target

open Classical in
/-- 5. `while_chain_scan`: unbounded pointer-chain search (models `type_is_subtype_base_chain`
and `next_nonempty_block`). -/
theorem while_chain_scan (env : CCallEnv) (c : CExpr) (body : CStmt)
    (nextField curVar : String) (target : CVal) (h0 : CHeap)
    (depth : Nat) (st0 : CState)
    (hitVal : CVal) (chainLen : CVal → Nat)
    (hlen_null : chainLen .null = 0)
    (hlen_step : ∀ o, chainLen (h0.fields o nextField) < chainLen (.ptr o))
    (hret0 : st0.ret = none) (hh0 : st0.heap = h0)
    (hcur0_bound : chainLen (st0.locals curVar) ≤ depth)
    (hc : ∀ s : CState,
      (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy = decide (s.locals curVar ≠ .null))
    (hstep : ∀ s : CState, s.ret = none → s.locals curVar ≠ .null → s.heap = h0 →
      let s' := execStmt env s body
      (s.locals curVar = target → s'.ret = some hitVal ∧ s'.heap = h0) ∧
      (s.locals curVar ≠ target → ∃ o, s.locals curVar = .ptr o ∧
        s'.ret = none ∧ s'.locals curVar = h0.fields o nextField ∧ s'.heap = h0)) :
    ∀ fuel : Nat, depth < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.heap = h0 ∧
      ((sfin.ret = some hitVal ∧ ∃ k, k ≤ depth ∧ ChainReaches h0 nextField k (st0.locals curVar) target) ∨
       (sfin.ret = none ∧ sfin.locals curVar = .null ∧
          ∀ k, k ≤ depth → ¬ ChainReaches h0 nextField k (st0.locals curVar) target ∨ target = .null)) := by
  intro fuel hfuel
  revert st0 depth
  induction fuel with
  | zero =>
      intro depth st0 _ _ _ hfuel
      exact absurd hfuel (Nat.not_lt_zero _)
  | succ n ih =>
      intro depth st0 hret0 hh0 hcur0_bound hfuel
      rw [while_succ]
      simp only [hret0, Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
      have ⟨hch, hcv⟩ := hc st0
      rw [hcv]
      by_cases hnull : st0.locals curVar = .null
      · have hd : decide (st0.locals curVar ≠ .null) = false := by simp [hnull]
        rw [hd]
        simp only [Bool.false_eq_true, ↓reduceIte]
        refine ⟨by rw [hch, hh0], Or.inr ⟨trivial, hnull, ?_⟩⟩
        intro k _
        by_cases ht : target = .null
        · exact Or.inr ht
        · left
          intro hr
          rw [hnull] at hr
          cases hr with
          | refl => exact ht rfl
      · have hd : decide (st0.locals curVar ≠ .null) = true := by simp [hnull]
        rw [hd]
        simp only [↓reduceIte]
        have hs := hstep { st0 with heap := (evalExpr env st0.locals st0.heap c).2 }
          hret0 hnull (by rw [hch, hh0])
        dsimp only at hs
        have hst_eq :
            ({ locals := st0.locals, heap := (evalExpr env st0.locals st0.heap c).2, ret := none } : CState) =
            { st0 with heap := (evalExpr env st0.locals st0.heap c).2 } := by
          cases st0; simp_all
        rw [hst_eq]
        generalize hdef : execStmt env { st0 with heap := (evalExpr env st0.locals st0.heap c).2 } body = s2 at hs ⊢
        by_cases hhit : st0.locals curVar = target
        · have ⟨hret', hh'⟩ := hs.1 hhit
          rw [hret']
          simp only [Option.isSome_some, ↓reduceIte]
          exact ⟨hh', Or.inl ⟨hret', 0, Nat.zero_le _, by rw [hhit]; exact ChainReaches.refl 0 target⟩⟩
        · have ⟨o, ho, hr', hcur', hh'⟩ := hs.2 hhit
          rw [hr']
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
          have hdec := hlen_step o
          rw [← ho] at hdec
          have hcl : chainLen (h0.fields o nextField) ≤ depth - 1 := by omega
          have hres := ih (depth - 1) s2 hr' hh' (by rw [hcur']; exact hcl) (by omega)
          rcases hres with ⟨hfh, hbranch⟩
          refine ⟨hfh, ?_⟩
          rcases hbranch with ⟨hretf, k, hk, hreach⟩ | ⟨hretf, hcurf, hno⟩
          · left
            refine ⟨hretf, k + 1, by omega, ?_⟩
            rw [ho]
            rw [hcur'] at hreach
            exact ChainReaches.step k o target hreach
          · right
            refine ⟨hretf, hcurf, fun k hk => ?_⟩
            by_cases ht : target = .null
            · exact Or.inr ht
            · left
              intro hr
              rw [ho] at hr
              cases hr with
              | refl => exact hhit ho
              | step k' _ _ htail =>
                  have := hno k' (by omega)
                  rcases this with hneg | htn
                  · exact hneg (by rwa [hcur'])
                  · exact ht htn

open Classical in
/-- 6. `while_cstr_scan`: unbounded null-terminated byte-buffer equality scan
(models `_PyUnicode_EqualToASCIIString`). -/
theorem while_cstr_scan (env : CCallEnv) (c : CExpr) (body : CStmt)
    (sBuf tBuf : Nat) (iVar : String) (maxLen : Nat) (h0 : CHeap) (st0 : CState)
    (k0 : Nat)
    (hnull_end : h0.arr sBuf maxLen = .int 0)
    (hret0 : st0.ret = none) (hi0 : st0.locals iVar = .int k0)
    (hh0 : st0.heap = h0) (hk0 : k0 ≤ maxLen)
    (hc : ∀ s : CState,
      (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy =
        decide (h0.arr sBuf (s.locals iVar |>.asInt?.getD 0) ≠ .int 0))
    (hstep : ∀ (k : Nat) (s : CState),
      s.ret = none → s.locals iVar = .int k → h0.arr sBuf k ≠ .int 0 → s.heap = h0 →
      let s' := execStmt env s body
      (h0.arr sBuf k ≠ h0.arr tBuf k → s'.ret = some (.int 0) ∧ s'.heap = h0) ∧
      (h0.arr sBuf k = h0.arr tBuf k → s'.ret = none ∧ s'.locals iVar = .int (k + 1) ∧ s'.heap = h0)) :
    ∀ fuel : Nat, maxLen - k0 < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.heap = h0 ∧
      ((∃ k : Nat, k0 ≤ k ∧ k ≤ maxLen ∧
          (∀ j : Nat, k0 ≤ j → j < k → h0.arr sBuf j ≠ .int 0 ∧ h0.arr sBuf j = h0.arr tBuf j) ∧
          h0.arr sBuf k = .int 0 ∧ sfin.ret = none ∧ sfin.locals iVar = .int k) ∨
       (∃ k : Nat, k0 ≤ k ∧ k < maxLen ∧
          h0.arr sBuf k ≠ h0.arr tBuf k ∧ sfin.ret = some (.int 0))) := by
  let Inv : CState → Prop := fun s =>
    ∃ k : Nat, s.ret = none ∧ s.locals iVar = .int k ∧ k0 ≤ k ∧ k ≤ maxLen ∧
      s.heap = h0 ∧
      (∀ j : Nat, k0 ≤ j → j < k → h0.arr sBuf j ≠ .int 0 ∧ h0.arr sBuf j = h0.arr tBuf j)
  let Post : CState → Prop := fun s =>
    s.heap = h0 ∧
    ((∃ k : Nat, k0 ≤ k ∧ k ≤ maxLen ∧
        (∀ j : Nat, k0 ≤ j → j < k → h0.arr sBuf j ≠ .int 0 ∧ h0.arr sBuf j = h0.arr tBuf j) ∧
        h0.arr sBuf k = .int 0 ∧ s.ret = none ∧ s.locals iVar = .int k) ∨
     (∃ k : Nat, k0 ≤ k ∧ k < maxLen ∧
        h0.arr sBuf k ≠ h0.arr tBuf k ∧ s.ret = some (.int 0)))
  let μ : CState → Nat := fun s => maxLen - (s.locals iVar |>.asInt?.getD 0).toNat
  intro fuel hfuel
  apply while_inv_measure env c body Inv Post μ fuel st0
  · exact ⟨k0, hret0, hi0, Nat.le_refl _, hk0, hh0, fun _ h1 h2 => by omega⟩
  · simpa [μ, hi0, CVal.asInt?] using hfuel
  · intro s ⟨_, hr, _⟩ hsome; rw [hr] at hsome; cases hsome
  · intro s ⟨k, hr, hi, hk1, hk2, hh, hall⟩ _ hfalse
    have ⟨hch, hcv⟩ := hc s
    rw [hcv] at hfalse
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_false_iff_not] at hfalse
    have hzero : h0.arr sBuf (k : Int) = .int 0 := Classical.not_not.mp hfalse
    exact ⟨by rw [hch, hh], Or.inl ⟨k, hk1, hk2, hall, hzero, hr, hi⟩⟩
  · intro s ⟨k, hr, hi, hk1, hk2, hh, hall⟩ _ htrue
    have ⟨hch, hcv⟩ := hc s
    rw [hcv] at htrue
    simp only [hi, CVal.asInt?, Option.getD_some, decide_eq_true_eq] at htrue
    have hk_lt : k < maxLen := by
      rcases Nat.lt_or_eq_of_le hk2 with hlt | heq
      · exact hlt
      · rw [heq] at htrue; exact absurd hnull_end htrue
    have hs := hstep k { s with heap := (evalExpr env s.locals s.heap c).2 } hr hi htrue (by rw [hch, hh])
    dsimp only at hs
    by_cases heq : h0.arr sBuf k = h0.arr tBuf k
    · have ⟨hr', hi', hh'⟩ := hs.2 heq
      refine ⟨(fun hs' => by rw [hr'] at hs'; cases hs'), (fun _ => ?_)⟩
      refine ⟨⟨k + 1, hr', by simpa using hi', by omega, by omega, hh', fun j hj1 hj2 => ?_⟩, ?_⟩
      · by_cases hjk : j = k
        · subst hjk; exact ⟨htrue, heq⟩
        · exact hall j hj1 (by omega)
      · simp only [μ, hi, hi', CVal.asInt?, Option.getD_some]; omega
    · have ⟨hret', hh'⟩ := hs.1 heq
      exact ⟨(fun _ => ⟨hh', Or.inr ⟨k, hk1, hk_lt, heq, hret'⟩⟩),
             (fun hn => by rw [hret'] at hn; cases hn)⟩

/-! ### Registered Gap 6b Properties -/

def whileRefines_spec : Prop :=
  ∀ (env : CCallEnv) (c : CExpr) (body : CStmt) (Inv : CState → Prop) (μ : CState → Nat)
    (f1 f2 : Nat) (st : CState),
    Inv st → μ st < f1 → μ st < f2 →
    (∀ s : CState, Inv s → s.ret = none →
      (evalExpr env s.locals s.heap c).1.truthy = true →
      let s2 := execStmt env { s with heap := (evalExpr env s.locals s.heap c).2 } body
      s2.ret = none → Inv s2 ∧ μ s2 < μ s) →
    execStmt env st (.whileLoop f1 c body) = execStmt env st (.whileLoop f2 c body)
theorem whileRefines_thm : whileRefines_spec := while_refines_spec

open Classical in
def whileChainScan_spec : Prop :=
  ∀ (env : CCallEnv) (c : CExpr) (body : CStmt)
    (nextField curVar : String) (target : CVal) (h0 : CHeap)
    (depth : Nat) (st0 : CState) (hitVal : CVal) (chainLen : CVal → Nat),
    chainLen .null = 0 →
    (∀ o, chainLen (h0.fields o nextField) < chainLen (.ptr o)) →
    st0.ret = none → st0.heap = h0 → chainLen (st0.locals curVar) ≤ depth →
    (∀ s : CState, (evalExpr env s.locals s.heap c).2 = s.heap ∧
      (evalExpr env s.locals s.heap c).1.truthy = decide (s.locals curVar ≠ .null)) →
    (∀ s : CState, s.ret = none → s.locals curVar ≠ .null → s.heap = h0 →
      let s' := execStmt env s body
      (s.locals curVar = target → s'.ret = some hitVal ∧ s'.heap = h0) ∧
      (s.locals curVar ≠ target → ∃ o, s.locals curVar = .ptr o ∧
        s'.ret = none ∧ s'.locals curVar = h0.fields o nextField ∧ s'.heap = h0)) →
    ∀ fuel : Nat, depth < fuel →
      let sfin := execStmt env st0 (.whileLoop fuel c body)
      sfin.heap = h0 ∧
      ((sfin.ret = some hitVal ∧ ∃ k, k ≤ depth ∧ ChainReaches h0 nextField k (st0.locals curVar) target) ∨
       (sfin.ret = none ∧ sfin.locals curVar = .null ∧
          ∀ k, k ≤ depth → ¬ ChainReaches h0 nextField k (st0.locals curVar) target ∨ target = .null))
open Classical in
theorem whileChainScan_thm : whileChainScan_spec := while_chain_scan

def entries : List Entry := [
  { id := "t2-loop-refines-fuel-indep"
    pyFile := "Objects/abstract.c"
    pyFns := ["while_refines_spec"]
    statement := "Fuel-independence of CStmt.whileLoop once fuel exceeds ranking measure μ st"
    source := "lean/PyLean/Tier2/WPLoopInv.lean"
    status := .proven
    prop := ``whileRefines_spec
    thm := some ``whileRefines_thm },
  { id := "t2-loop-chain-scan"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_is_subtype_base_chain"]
    statement := "Unbounded pointer-chain reachability combinator matching CPython base-chain loops"
    source := "lean/PyLean/Tier2/WPLoopInv.lean"
    status := .proven
    prop := ``whileChainScan_spec
    thm := some ``whileChainScan_thm }
]

end PyLean.Tier2.WPLoopInv
