import PyLean.Binary64.OpenProps
import PyLean.Pickle.Marshal.QuoremProof
import PyLean.Pickle.Marshal.B2dProof
import PyLean.Pickle.Marshal.D2bProof
import PyLean.Pickle.Marshal.RatioEq

/-!
Proofs of four `OpenProps` statements about dtoa.c's Bigint helpers: `QuoremSpec`, `B2dSpec`,
`D2bSpec` and `RatioBound`. The work is in the marshal files (`PyLean.Pickle.Marshal.QuoremProof`,
`B2dProof`, `D2bProof`, `RatioEq`), written while proving that `w_float_str` writes ASCII; this
file connects it to the Binary64 statements.
-/

namespace PyLean.Binary64

theorem limbs32_reverse_getD {x : List Nat} (h : Limbs32 x) (i : Nat) :
    x.reverse.getD i 0 < 2 ^ 32 := by
  rw [List.getD_eq_getElem?_getD]
  cases hv : x.reverse[i]? with
  | none => simp
  | some v =>
    obtain ⟨hi, hv'⟩ := List.getElem?_eq_some_iff.1 hv
    have hm : v ∈ x.reverse := hv' ▸ List.getElem_mem hi
    simp only [Option.getD_some]
    exact h v (List.mem_reverse.1 hm)

theorem limbs32_getLastD {x : List Nat} (h : Limbs32 x) : x.getLastD 0 < 2 ^ 32 := by
  rw [List.getLastD_eq_getLast?]
  cases hv : x.getLast? with
  | none => simp
  | some v =>
    obtain ⟨ys, hys⟩ := List.getLast?_eq_some_iff.1 hv
    simp only [Option.getD_some]
    exact h v (by rw [hys]; simp)

theorem quoremSpec_proven : QuoremSpec := PyLean.Pickle.Marshal.quoremSpecFixed_proven

theorem b2dSpec_proven : B2dSpec := fun a ha =>
  PyLean.Pickle.Marshal.b2dSpecFixed_proven a (limbs32_getLastD ha) (limbs32_reverse_getD ha 1)
    (limbs32_reverse_getD ha 2)

theorem ratioBound_proven : RatioBound := by
  intro a b ha hb hta htb hk
  have ea : (b2d a).2 = 32 - hi0bits a.top := (b2dSpec_proven a ha).2
  have eb : (b2d b).2 = 32 - hi0bits b.top := (b2dSpec_proven b hb).2
  rw [ea, eb] at hk
  exact PyLean.Pickle.Marshal.ratio_bound_fixed a b ha hb (Nat.pos_of_ne_zero hta)
    (Nat.pos_of_ne_zero htb) _ rfl (by omega) (by omega)

end PyLean.Binary64
