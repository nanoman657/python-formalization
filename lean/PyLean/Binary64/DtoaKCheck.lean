import PyLean.Binary64.Dtoa

/-!
Standalone kernel-checked certificate verifying the linear `log10` approximation
margin in `_Py_dg_dtoa` for all exponents `k ∈ [-324, 309]`.
Isolated in its own module so the `decide +kernel` check is cached once in `.olean`.
-/

namespace PyLean.Binary64

def checkOneK (k : Int) : Bool :=
  if 0 ≤ k then
    let n : Nat := k.toNat
    let p5 : Nat := 5 ^ n
    let b : Nat := p5.log2
    let i : Int := (n : Int) + (b : Int)
    let m : Int := (((p5 * (2 ^ 31 : Nat)) / (2 ^ b : Nat) : Nat) : Int)
    let lhs : Int := (m - 3 * 2 ^ 30) * 289529654602168 +
      2 ^ 31 * (176091259055800 + i * 301029995663981 - k * 10 ^ 15)
    decide (2 ^ 31 * 5 * 10 ^ 6 ≤ lhs)
  else
    let n : Nat := (-k).toNat
    let p5 : Nat := 5 ^ n
    let b : Nat := p5.log2 + 1
    let i : Int := -((n + b : Nat) : Int)
    let m : Int := (((2 ^ (b + 31) : Nat) / p5 : Nat) : Int)
    let lhs : Int := (m - 3 * 2 ^ 30) * 289529654602168 +
      2 ^ 31 * (176091259055800 + i * 301029995663981 - k * 10 ^ 15)
    decide (2 ^ 31 * 5 * 10 ^ 6 ≤ lhs)

def checkAllK : Nat → Bool
  | 0 => true
  | j + 1 => checkOneK (-324 + (j : Int)) && checkAllK j

theorem checkAllK_ok : checkAllK 634 = true := by decide +kernel

theorem checkAllK_get (j : Nat) (hj : j < 634) : checkOneK (-324 + (j : Int)) = true := by
  have hgen : ∀ (n j : Nat), checkAllK n = true → j < n → checkOneK (-324 + (j : Int)) = true := by
    intro n
    induction n with
    | zero => intro _ _ h; omega
    | succ n ih =>
      intro j h hj'
      unfold checkAllK at h
      simp only [Bool.and_eq_true] at h
      by_cases he : j = n
      · subst he; exact h.1
      · exact ih j h.2 (by omega)
  exact hgen 634 j checkAllK_ok hj

end PyLean.Binary64
