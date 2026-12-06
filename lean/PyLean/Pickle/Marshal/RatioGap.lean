import PyLean.Pickle.Marshal.B2dProof

/-!
`RatioBound` has no hypothesis on the size difference of its arguments. `ratio` (dtoa.c:1087-1103)
adds `k * Exp_msk1` to the high word of one double, with `k = 32 * (a.wds - b.wds) + ...`, and
for `a` many limbs longer than `b` that addition leaves the exponent field (it wraps into the sign
bit), so the result is nowhere near `a / b`. The counterexample is `a = 2^1280`, `b = 1`.
This is a statement-level gap in the model; the C callers keep the operands close in size. It is not a
CPython bug. The corrected statement needs a bound on `k`, so that `1023 + k` stays below 2047.
-/

namespace PyLean.Pickle.Marshal

open PyLean PyLean.Binary64 PyLean.Binary64.Bigint

theorem ratioBound_far_sizes_refuted : ¬ RatioBound := by
  intro h
  have := h { sign := false, x := List.replicate 40 0 ++ [1] } { sign := false, x := [1] }
    (by decide +kernel) (by decide +kernel)
  revert this
  decide +kernel

end PyLean.Pickle.Marshal
