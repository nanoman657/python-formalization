import PyLean.Pickle.Marshal.DtoaSmall2
import PyLean.Pickle.Marshal.DtoaGlue

/-!
# Monotonicity of the `log10` estimate of dtoa.c:2400

`ds = (d2 - 1.5) * 0.289529654602168 + 0.1760912590558 + i1 * 0.301029995663981`, evaluated in
binary64. Rounding is monotone, so `ds` is monotone in `d2`.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64 F64

theorem mono_core (r r' : Rat) (c : Int) (hc : c.natAbs < 2 ^ 53) (h1 : -(c : Rat) ≤ r)
    (h2 : r ≤ (c : Rat)) (h1' : -(c : Rat) ≤ r') (h2' : r' ≤ (c : Rat)) (hle : r ≤ r') :
    (ofRat r).isFinite = true ∧ (ofRat r').isFinite = true ∧ -(c : Rat) ≤ (ofRat r).toRat ∧
      (ofRat r).toRat ≤ (c : Rat) ∧ -(c : Rat) ≤ (ofRat r').toRat ∧ (ofRat r').toRat ≤ (c : Rat) ∧
      (ofRat r).toRat ≤ (ofRat r').toRat := by
  obtain ⟨a1, a2, a3⟩ := ofRat_bracket r c hc h1 h2
  obtain ⟨b1, b2, b3⟩ := ofRat_bracket r' c hc h1' h2'
  exact ⟨a1, b1, a2, a3, b2, b3, ofRat_toRat_mono r r' hle a1 b1⟩

theorem add_ofRat {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hf : (ofRat (x.toRat + y.toRat)).isFinite = true) :
    (F64.add x y).isFinite = true ∧ (F64.add x y).toRat = (ofRat (x.toRat + y.toRat)).toRat := by
  refine ⟨?_, toRat_add_of_finite x y hx hy⟩
  unfold F64.add
  simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hy, isInf_false_of_finite hx,
    isInf_false_of_finite hy, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · exact zero_isFinite _
  · exact hf

/-- A one-step monotone bracket: the shape shared by the three operations. -/
structure Step (a b : F64) (c : Int) : Prop where
  fa : a.isFinite = true
  fb : b.isFinite = true
  ba : -(c : Rat) ≤ a.toRat ∧ a.toRat ≤ (c : Rat)
  bb : -(c : Rat) ≤ b.toRat ∧ b.toRat ≤ (c : Rat)
  le : a.toRat ≤ b.toRat

theorem sub_step {x x' y : F64} (hx : x.isFinite = true) (hx' : x'.isFinite = true)
    (hy : y.isFinite = true) (c : Int) (hc : c.natAbs < 2 ^ 53)
    (h1 : -(c : Rat) ≤ x.toRat - y.toRat) (h2 : x.toRat - y.toRat ≤ (c : Rat))
    (h1' : -(c : Rat) ≤ x'.toRat - y.toRat) (h2' : x'.toRat - y.toRat ≤ (c : Rat))
    (hle : x.toRat ≤ x'.toRat) : Step (F64.sub x y) (F64.sub x' y) c := by
  have hle' : x.toRat - y.toRat ≤ x'.toRat - y.toRat := by grind
  obtain ⟨f1, f2, a1, a2, b1, b2, m⟩ := mono_core _ _ c hc h1 h2 h1' h2' hle'
  obtain ⟨g1, g2⟩ := sub_ofRat hx hy f1
  obtain ⟨g1', g2'⟩ := sub_ofRat hx' hy f2
  exact ⟨g1, g1', by rw [g2]; exact ⟨a1, a2⟩, by rw [g2']; exact ⟨b1, b2⟩, by rw [g2, g2']; exact m⟩

theorem add_step {x x' y : F64} (hx : x.isFinite = true) (hx' : x'.isFinite = true)
    (hy : y.isFinite = true) (c : Int) (hc : c.natAbs < 2 ^ 53)
    (h1 : -(c : Rat) ≤ x.toRat + y.toRat) (h2 : x.toRat + y.toRat ≤ (c : Rat))
    (h1' : -(c : Rat) ≤ x'.toRat + y.toRat) (h2' : x'.toRat + y.toRat ≤ (c : Rat))
    (hle : x.toRat ≤ x'.toRat) : Step (F64.add x y) (F64.add x' y) c := by
  have hle' : x.toRat + y.toRat ≤ x'.toRat + y.toRat := by grind
  obtain ⟨f1, f2, a1, a2, b1, b2, m⟩ := mono_core _ _ c hc h1 h2 h1' h2' hle'
  obtain ⟨g1, g2⟩ := add_ofRat hx hy f1
  obtain ⟨g1', g2'⟩ := add_ofRat hx' hy f2
  exact ⟨g1, g1', by rw [g2]; exact ⟨a1, a2⟩, by rw [g2']; exact ⟨b1, b2⟩, by rw [g2, g2']; exact m⟩

theorem mul_step {x x' y : F64} (hx : x.isFinite = true) (hx' : x'.isFinite = true)
    (hy : y.isFinite = true) (hy0 : 0 ≤ y.toRat) (c : Int) (hc : c.natAbs < 2 ^ 53)
    (h1 : -(c : Rat) ≤ x.toRat * y.toRat) (h2 : x.toRat * y.toRat ≤ (c : Rat))
    (h1' : -(c : Rat) ≤ x'.toRat * y.toRat) (h2' : x'.toRat * y.toRat ≤ (c : Rat))
    (hle : x.toRat ≤ x'.toRat) : Step (F64.mul x y) (F64.mul x' y) c := by
  have hle' : x.toRat * y.toRat ≤ x'.toRat * y.toRat := Rat.mul_le_mul_of_nonneg_right hle hy0
  obtain ⟨f1, f2, a1, a2, b1, b2, m⟩ := mono_core _ _ c hc h1 h2 h1' h2' hle'
  obtain ⟨g1, g2⟩ := mul_ofRat hx hy f1
  obtain ⟨g1', g2'⟩ := mul_ofRat hx' hy f2
  exact ⟨g1, g1', by rw [g2]; exact ⟨a1, a2⟩, by rw [g2']; exact ⟨b1, b2⟩, by rw [g2, g2']; exact m⟩

def dsOf (d2' : F64) (i1 : Int) : F64 :=
  F64.add
    (F64.add (F64.mul (F64.sub d2' (F64.ofBits 0x3ff8000000000000))
        (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
      (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
    (F64.mul (F64.ofInt i1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))

theorem dK_ds (u d2' : F64) (i1 : Int) :
    dK u d2' i1 =
      (let ds := dsOf d2' i1
       let k0 := ds.truncInt
       let k1 := if F64.lt ds d0 && F64.ne ds (F64.ofInt k0) then k0 - 1 else k0
       if 0 ≤ k1 && k1 ≤ Ten_pmax then
         (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false)
       else (k1, true)) := rfl

theorem const_facts :
    ((F64.ofBits 0x3ff8000000000000).isFinite = true ∧
      (F64.ofBits 0x3ff8000000000000).toRat = 3 / 2) ∧
    (∀ q : Rat, q = mkRat 289529654602168 (10 ^ 15) ∨ q = mkRat 1760912590558 (10 ^ 13) ∨
        q = mkRat 301029995663981 (10 ^ 15) →
      (F64.ofRat q).isFinite = true ∧ 0 ≤ (F64.ofRat q).toRat ∧ (F64.ofRat q).toRat ≤ 1) := by
  refine ⟨by decide +kernel, ?_⟩
  intro q hq
  rcases hq with rfl | rfl | rfl <;> decide +kernel

theorem mulb (s c M : Rat) (hs1 : -M ≤ s) (hs2 : s ≤ M) (hc0 : 0 ≤ c) (hc1 : c ≤ 1) :
    -M ≤ s * c ∧ s * c ≤ M := by
  have hM : 0 ≤ M := by grind
  have a1 := Rat.mul_le_mul_of_nonneg_right hs2 hc0
  have a2 := Rat.mul_le_mul_of_nonneg_right hs1 hc0
  have b1 := Rat.mul_le_mul_of_nonneg_left hc1 hM
  grind

set_option maxRecDepth 8192 in
theorem ds_mono (x one : F64) (hxf : x.isFinite = true) (hof : one.isFinite = true)
    (hx1 : 1 ≤ x.toRat) (hx2 : x.toRat ≤ 2) (ho : one.toRat = 1) (i1 : Int)
    (hi1 : -1023 ≤ i1) (hi2 : i1 ≤ 1023) :
    (dsOf one i1).toRat ≤ (dsOf x i1).toRat ∧ (dsOf x i1).isFinite = true ∧
      (dsOf x i1).toRat ≤ ((1025 : Int) : Rat) := by
  obtain ⟨⟨c15f, c15v⟩, hcs⟩ := const_facts
  obtain ⟨c1f, c1a, c1b⟩ := hcs _ (Or.inl rfl)
  obtain ⟨c2f, c2a, c2b⟩ := hcs _ (Or.inr (Or.inl rfl))
  obtain ⟨c3f, c3a, c3b⟩ := hcs _ (Or.inr (Or.inr rfl))
  unfold dsOf
  generalize hc1 : F64.ofRat (mkRat 289529654602168 (10 ^ 15)) = c1 at *
  generalize hc2 : F64.ofRat (mkRat 1760912590558 (10 ^ 13)) = c2 at *
  generalize hc3 : F64.ofRat (mkRat 301029995663981 (10 ^ 15)) = c3 at *
  generalize hc15 : F64.ofBits 0x3ff8000000000000 = c15 at *
  have k1 : ((1 : Int) : Rat) = 1 := by decide
  have k2 : ((2 : Int) : Rat) = 2 := by decide
  have k3 : ((1025 : Int) : Rat) = 1025 := by decide
  have k4 : ((1023 : Int) : Rat) = 1023 := by decide
  have st1 := sub_step (x := one) (x' := x) hof hxf c15f 1 (by decide)
    (by rw [ho, c15v]; grind) (by rw [ho, c15v]; grind) (by rw [c15v]; grind)
    (by rw [c15v]; grind) (by rw [ho]; grind)
  have m1 := mulb _ _ ((1 : Int) : Rat) st1.ba.1 st1.ba.2 c1a c1b
  have m1' := mulb _ _ ((1 : Int) : Rat) st1.bb.1 st1.bb.2 c1a c1b
  have st2 := mul_step (x := F64.sub one c15) (x' := F64.sub x c15) st1.fa st1.fb c1f c1a 1
    (by decide) m1.1 m1.2 m1'.1 m1'.2 st1.le
  obtain ⟨s2a1, s2a2⟩ := st2.ba
  obtain ⟨s2b1, s2b2⟩ := st2.bb
  have st3 := add_step (x := F64.mul (F64.sub one c15) c1) (x' := F64.mul (F64.sub x c15) c1)
    (y := c2) st2.fa st2.fb c2f 2 (by decide) (by grind) (by grind) (by grind) (by grind) st2.le
  have hIv := IV_ofInt i1 (by omega)
  have hMv : (F64.mul (F64.ofInt i1) c3).isFinite = true ∧
      -((1023 : Int) : Rat) ≤ (F64.mul (F64.ofInt i1) c3).toRat ∧
      (F64.mul (F64.ofInt i1) c3).toRat ≤ ((1023 : Int) : Rat) := by
    have hq1 : -(1023 : Rat) ≤ (i1 : Rat) := by
      have h : ((-1023 : Int) : Rat) ≤ (i1 : Rat) := by exact_mod_cast hi1
      have e : ((-1023 : Int) : Rat) = -(1023 : Rat) := by decide
      rw [e] at h; exact h
    have hq2 : (i1 : Rat) ≤ 1023 := by exact_mod_cast hi2
    have mb := mulb (i1 : Rat) _ 1023 hq1 hq2 c3a c3b
    have hr : (F64.ofInt i1).toRat * c3.toRat = (i1 : Rat) * c3.toRat := by rw [hIv.2.1]
    obtain ⟨f, a1, a2⟩ := ofRat_bracket ((F64.ofInt i1).toRat * c3.toRat) 1023 (by decide)
      (by rw [hr, k4]; exact mb.1) (by rw [hr, k4]; exact mb.2)
    obtain ⟨g1, g2⟩ := mul_ofRat hIv.1 c3f f
    exact ⟨g1, by rw [g2]; exact a1, by rw [g2]; exact a2⟩
  obtain ⟨hMf, hMa, hMb⟩ := hMv
  obtain ⟨s3a1, s3a2⟩ := st3.ba
  obtain ⟨s3b1, s3b2⟩ := st3.bb
  have st4 := add_step (x := F64.add (F64.mul (F64.sub one c15) c1) c2)
    (x' := F64.add (F64.mul (F64.sub x c15) c1) c2) (y := F64.mul (F64.ofInt i1) c3)
    st3.fa st3.fb hMf 1025 (by decide) (by grind) (by grind) (by grind) (by grind) st3.le
  exact ⟨st4.le, st4.fb, st4.bb.2⟩

end PyLean.Pickle.Marshal
