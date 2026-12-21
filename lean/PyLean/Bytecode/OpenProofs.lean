import PyLean.Bytecode.IterObj
import PyLean.Bytecode.FrameProps

/-!
Proofs of Wave 8b open entries in `PyLean.Bytecode`.
-/

namespace PyLean.Bytecode.OpenProofs

open PyLean PyLean.Bytecode.IterObj PyLean.Bytecode.FrameObj

/-! ### 1. `bytecode-iter-setstate` -/

theorem iterSetstate_proven : IterObj.IterSetstate := by
  intro it i hidx
  simp only [iterSetstate]
  split
  · constructor
    · dsimp; split <;> omega
    · rfl
  · exact ⟨hidx, rfl⟩

/-! ### 2. `bytecode-iter-len-reduce` -/

theorem iterLenReduce_proven : IterObj.IterLenReduce := by
  intro it n hidx hheld
  constructor
  · intro h hlen
    simp only [iterLen, hheld, ↓reduceIte] at hlen
    split at hlen
    · cases hlen; omega
    · cases hlen; omega
  · simp only [iterSetstate, iterReduce, hheld, ↓reduceIte]
    have hnot : ¬ (it.index < 0) := by omega
    simp [hnot]

/-! ### 3. `bytecode-anext-coroutine` -/

theorem anextCoroutine_proven : IterObj.AnextCoroutine := by
  intro σ α resume dflt n s hno
  unfold runAwait
  dsimp only
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    simp only [runAnext, runAwait.go, anextIternext, id_eq, ↓reduceIte]
    cases hr : resume s with
    | mk s' r =>
      cases r with
      | yield v =>
        simp only [ih s', id_eq]
      | ret v => rfl
      | stopAsync =>
        exact absurd ⟨s', hr⟩ (hno s)
      | raise e => rfl

/-! ### 4. `bytecode-enum-reduce` -/

private def enumInv (en : Enum) : Prop :=
  ∀ l, en.longindex = some l → en.index = ssizeMax

private theorem enumInv_new (start : Int) : enumInv (enumNew start) := by
  intro l hl
  unfold enumNew at hl ⊢
  split at hl
  · cases hl
  · rename_i h
    simp [h]

private theorem enumInv_next {en : Enum} (h : enumInv en) : enumInv (enumNext en).1 := by
  intro l hl
  unfold enumNext at hl ⊢
  split
  · rename_i heq
    simp only [heq, ↓reduceIte, enumNextLong] at hl ⊢
  · rename_i hne
    simp only [hne, ↓reduceIte] at hl
    exact absurd (h l hl) hne

private theorem enumReduce_next {en : Enum} (h : enumInv en) :
    enumReduce (enumNext en).1 = enumReduce en + 1 := by
  unfold enumNext
  split
  · rename_i heq
    simp only [enumNextLong, enumReduce]
    cases hl : en.longindex with
    | none => simp [Option.getD, heq]
    | some l => simp [Option.getD]
  · rename_i hne
    cases hl : en.longindex with
    | none => simp [enumReduce, hl]
    | some l => exact absurd (h l hl) hne

private theorem foldl_enumNext (xs : List Nat) (en : Enum) (h : enumInv en) :
    enumInv (xs.foldl (fun e _ => (enumNext e).1) en) ∧
    enumReduce (xs.foldl (fun e _ => (enumNext e).1) en) = enumReduce en + xs.length := by
  induction xs generalizing en with
  | nil => simp [h]
  | cons _ xs ih =>
    simp only [List.foldl_cons, List.length_cons]
    obtain ⟨hinv, hred⟩ := ih (enumNext en).1 (enumInv_next h)
    refine ⟨hinv, ?_⟩
    rw [hred, enumReduce_next h]
    omega

private theorem enumReduce_new (start : Int) : enumReduce (enumNew start) = start := by
  unfold enumNew
  split <;> rfl

theorem enumReduce_proven : IterObj.EnumReduce := by
  intro start k n
  have h := (foldl_enumNext (List.range k) (enumNew start) (enumInv_new start)).2
  rw [h, enumReduce_new, List.length_range]
  exact enumCounts_proven (start + k) n

/-! ### 5. `bytecode-reversed-setstate` -/

theorem revSetstate_proven : IterObj.RevSetstate := by
  intro ro n i r hn hset
  unfold revSetstate at hset
  by_cases hneg : ro.index = -1
  · simp only [hneg, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, Except.ok.injEq] at hset
    refine ⟨fun _ => hset.symm, fun hne => absurd hneg hne⟩
  · have hbne : (ro.index != -1) = true := by simp [hneg]
    simp only [hbne, ↓reduceIte, Except.ok.injEq] at hset
    subst hset
    refine ⟨fun heq => absurd heq hneg, fun _ => ?_⟩
    have hbounds : -1 ≤ (if i < -1 then -1 else if i > n - 1 then n - 1 else i) ∧
        (if i < -1 then -1 else if i > n - 1 then n - 1 else i) ≤ n - 1 := by
      split
      · omega
      · split <;> omega
    refine ⟨hbounds.1, hbounds.2, ?_⟩
    intro h hlen
    simp only [revLen] at hlen
    by_cases h1 : (if i < -1 then -1 else if i > n - 1 then n - 1 else i) = -1
    · simp only [h1, ↓reduceIte, Except.ok.injEq] at hlen
      omega
    · simp only [h1, ↓reduceIte, Except.ok.injEq] at hlen
      subst hlen
      split <;> omega

/-! ### 6. `bytecode-frame-push-pop` -/

theorem pushPop_proven : FrameObj.PushPop := by
  intro s k hs hlt hk
  have hu : asU64 s < WILL_OVERFLOW := by
    unfold asU64 WILL_OVERFLOW
    have hmod : s % (2 : Int) ^ 64 = s := Int.emod_eq_of_lt hs (by omega)
    rw [hmod]
    omega
  have hpush : pushValue s k = s * 8 + k := by
    unfold pushValue
    have hnot : ¬ (WILL_OVERFLOW ≤ asU64 s) := by omega
    simp [hnot]
  rw [hpush]
  constructor
  · unfold popValue
    rw [Int.fdiv_eq_ediv]
    simp
    omega
  · unfold topOfStack
    rw [Int.fmod_eq_emod]
    simp
    omega

end PyLean.Bytecode.OpenProofs
