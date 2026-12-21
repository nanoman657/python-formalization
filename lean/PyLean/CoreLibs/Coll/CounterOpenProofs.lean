import PyLean.CoreLibs.Coll.CounterProps4

/-!
Open proof for `coll-counter-total` (`TotalTracksUpdate`).
-/

namespace PyLean.CoreLibs.Coll

open PyLean

private theorem values_sum_stepI {κ : Type} [DecidableEq κ] (c : Int) :
    ∀ (d : D κ Int) (x : κ),
      (D.values (stepI c d x)).sum = (D.values d).sum + c
  | [], x => by
    simp [stepI, D.set, D.get?, D.values]
  | (a, b) :: t, x => by
    by_cases h : a = x
    · subst h
      simp [stepI, D.set, D.get?, D.values]
      omega
    · have ih := values_sum_stepI c t x
      simp only [stepI, D.get?, h, ↓reduceIte, D.set, D.values, List.map_cons, List.sum_cons] at ih ⊢
      omega

private theorem values_sum_foldl_stepI {κ : Type} [DecidableEq κ] (c : Int) :
    ∀ (xs : List κ) (d : D κ Int),
      (D.values (xs.foldl (stepI c) d)).sum = (D.values d).sum + c * (xs.length : Int)
  | [], d => by simp
  | x :: xs, d => by
    simp only [List.foldl_cons, List.length_cons]
    rw [values_sum_foldl_stepI c xs (stepI c d x), values_sum_stepI c d x]
    simp only [Int.natCast_add, Int.natCast_one, Int.mul_add, Int.mul_one]
    omega

theorem totalTracksUpdate_proven : TotalTracksUpdate := by
  intro κ _ K xs d _ hh
  unfold total intSum FIt.ofList
  rw [update_iter_int K xs none d hh]
  simp only [values_sum_foldl_stepI 1 xs d, Int.one_mul, Except.map]

end PyLean.CoreLibs.Coll
