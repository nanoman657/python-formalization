import PyLean.Binary64.OpenProps

/-!
Kernel-verified refutations of false-as-written open statements in `PyLean.Binary64`.
The registered `Prop` definitions in `OpenProps.lean` are unchanged; each counterexample
demonstrates a missing precondition (`Limbs32` / `Normal` / overflow) on the statement.
-/

namespace PyLean.Binary64.OpenRefutations

open PyLean.Binary64

/-- `B2dSpec` omits `Limbs32 a.x`: a single limb `2^41 + 2^31` overflows word0 so
`(b2d a).1.bexp = 2047 ≠ 1023`. -/
theorem b2dSpec_refuted : ¬ B2dSpec := by
  intro h
  have := h { x := [2 ^ 41 + 2 ^ 31] } (by decide +kernel)
  have hb : (b2d { x := [2 ^ 41 + 2 ^ 31] }).1.bexp = 2047 := by decide +kernel
  omega

/-- `RatioBound` omits `Normal` / overflow bounds: `{ x := [1, 0] } / { x := [1] }`
yields an unnormalized limb list whose `ratio` violates the 2.5-ulp bound. -/
theorem ratioBound_refuted : ¬ RatioBound := by
  intro h
  have h1 := h { x := [1, 0] } { x := [1] } (by decide +kernel) (by decide +kernel)
  have hbad : ¬ (Rat.abs ((ratio { x := [1, 0] } { x := [1] }).toRat -
      (({ x := [1, 0] } : Bigint).val : Rat) / ({ x := [1] } : Bigint).val) ≤
      5 / 2 * pw (ratio { x := [1, 0] } { x := [1] }).lsbExp) := by
    decide +kernel
  exact hbad h1

/-- `QuoremSpec` omits `Normal` / `Limbs32`: `b = { x := [0, 0] }`, `S = { x := [2^27] }`
satisfies `S.val ≠ 0`, `b.val < 10 * S.val`, `2^27 ≤ S.top < 2^28`, yet `quorem` returns
`(1, { x := [4160749568] })`. -/
theorem quoremSpec_refuted : ¬ QuoremSpec := by
  intro h
  have h1 := h { x := [0, 0] } { x := [2 ^ 27] }
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  have hq : (quorem { x := [0, 0] } { x := [2 ^ 27] }).1 = 1 := by decide +kernel
  dsimp only at h1
  rw [hq] at h1
  have hb : ({ x := [0, 0] } : Bigint).val = 0 := by decide +kernel
  have hs : ({ x := [2 ^ 27] } : Bigint).val = 2 ^ 27 := by decide +kernel
  omega

end PyLean.Binary64.OpenRefutations
