import PyLean.CoreLibs.Rand.F64Inst
import PyLean.CoreLibs.Rand.Dist

/-!
Statements about float values that are still open, over the exact binary64 model
`F64` with any C library `RandLibm` (none of them calls libm).
-/

namespace PyLean.CoreLibs.Rand

open PyLean Flt PyLean.Binary64

/-- For `n >= 2**53`, `floor(random() * n)` is below `n`
(`_randbelow_without_getrandbits`, Lib/random.py:266). -/
def RandbelowWithoutHuge : Prop :=
  ∀ (n : Nat) [RandLibm] (r x : F64) (v : Int), 2 ^ 53 ≤ n → Flt.le 0.0 r = true → Flt.lt r 1.0 = true →
    Flt.ofInt (n : Int) = some x → mathFloor (r * x) = .ok v → 0 ≤ v ∧ v < n

/-- For `n > 0`, `population[floor(random() * n)]` is in range (`choices`,
Lib/random.py:473), so `choices` on a non-empty population raises no `IndexError`. -/
def ChoicesIndexInRange : Prop :=
  ∀ (n : Nat) [RandLibm] (r x : F64) (v : Int), 0 < n → Flt.le 0.0 r = true → Flt.lt r 1.0 = true →
    Flt.ofInt (n : Int) = some x → mathFloor (r * (x + 0.0)) = .ok v → 0 ≤ v ∧ v < n

/-- `a + (b - a) * random()` lies in `[a, b]` when `b - a` does not overflow
(`uniform`, Lib/random.py:501). -/
def UniformInRange : Prop :=
  ∀ [RandLibm] (a b r : F64), Flt.le a b = true → isFinite (b - a) = true →
    Flt.le 0.0 r = true → Flt.lt r 1.0 = true →
    Flt.le a (a + (b - a) * r) = true ∧ Flt.le (a + (b - a) * r) b = true

/-- `binomialvariate(n, p)` lies in `[0, n]` for a generator with `random()` in
`[0, 1)` (docstring, Lib/random.py:797-799). -/
def BinomialInRange : Prop :=
  ∀ [RandLibm] (σ : Type) (g : Gen σ F64) (fuel depth : Nat) (n : Int) (p : F64) (s s' : σ) (r : Int),
    (∀ t, Flt.le 0.0 (g.random t).1 = true ∧ Flt.lt (g.random t).1 1.0 = true) →
    binomialvariate g fuel depth n p s = (.ok r, s') → 0 ≤ r ∧ r ≤ n

/-- Witness `RandLibm` whose `log2` returns `1.0` on `0.75`, `-1.0` on `0.5`, and `4.0` on `0.0625`. -/
private def badBinomLibm : RandLibm where
  log := id
  log2 x :=
    if x.bits == (F64.ofRat (mkRat 3 4)).bits then F64.ofInt 1
    else if x.bits == (F64.ofRat (mkRat 1 2)).bits then F64.ofInt (-1)
    else F64.ofInt 4
  exp := id
  sin := id
  cos := id
  acos := id
  pow x _ := x

private def badBinomGen : Gen Nat F64 where
  random k := (if k < 3 then F64.ofRat (mkRat 1 2) else F64.ofRat (mkRat 1 16), k + 1)
  getrandbits _ s := (.ok 0, s)

/-- `BinomialInRange` is false as stated because `RandLibm` is universally quantified with no
constraint on `log2`. On `n = 2`, `p = 0.25`, `badBinomLibm.log2 0.75 = 1.0` and three draws of
`0.5` yield `v = -1` (keeping `y = 0` while `x` climbs to `3`), then `0.0625` ends the loop
with `.ok 3`, violating `3 ≤ 2`. -/
theorem binomialInRange_refuted : ¬ BinomialInRange := by
  intro h
  letI : RandLibm := badBinomLibm
  have hgen : ∀ t : Nat, Flt.le (0.0 : F64) (badBinomGen.random t).1 = true ∧
      Flt.lt (badBinomGen.random t).1 (1.0 : F64) = true := by
    intro t
    by_cases ht : t < 3
    · simp only [badBinomGen, ht, ↓reduceIte]; decide +kernel
    · simp only [badBinomGen, ht, ↓reduceIte]; decide +kernel
  have heq : binomialvariate badBinomGen 10 1 2 (F64.ofRat (mkRat 1 4)) 0 = (.ok 3, 4) := by
    decide +kernel
  have hbd := h Nat badBinomGen 10 1 2 (F64.ofRat (mkRat 1 4)) 0 4 3 hgen heq
  omega

end PyLean.CoreLibs.Rand
