import PyLean.Pickle.Marshal.D2bProof

/-!
# `QuoremSpec` (Binary64 row `dtoa-quorem`) is false as stated

The statement has no hypothesis that `b` is trimmed (top limb nonzero). `quorem` compares by
limb count first (`cmp`, dtoa.c:821-848), so an untrimmed `b` with more limbs than `S` looks
bigger, and `quorem` subtracts `S` from a smaller number and wraps. The callers in dtoa.c and
strtod keep `b` trimmed (`multadd` and `quorem` itself trim), so the row needs that hypothesis,
and the proof of the corrected statement is the next step. This file only records that the
row as it stands cannot be proven; it changes no registry row.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64

/-- `b = 5` written with a high zero limb, `S = 2^27`: `quorem` returns digit 1 and a remainder
above `S`, so neither conclusion of `QuoremSpec` holds. -/
theorem quoremSpec_untrimmed_refuted : ¬ QuoremSpec := by
  intro h
  have := h { x := [5, 0] } { x := [2 ^ 27] } (by decide) (by decide) (by decide) (by decide)
  revert this
  decide +kernel
