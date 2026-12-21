import PyLean.Binary64.OpenProps
import PyLean.Binary64.Props4
import PyLean.Binary64.CompareProps
import PyLean.Binary64.Pack4Props
import PyLean.Binary64.FloatRem

/-!
Proofs for open entries in `PyLean.Binary64`:
- `pack2RoundTrip_proven : Pack2RoundTrip`
- `floatRoundHalfEven_proven : FloatRoundHalfEven`
- `floatHashNumericTower_proven : FloatHashNumericTower`
- `hexRoundTrip_proven : HexRoundTrip`
-/

namespace PyLean.Binary64

open F64

/-! ## Shared dyadic exactness helpers -/

private theorem rat_half_eq : mkRat 1 2 = 1 / 2 := by
  rw [show mkRat 1 2 = mkRat (1 : Int) 2 from rfl, Rat.mkRat_eq_div]; rfl

private theorem rat_pw_neg_one : pw (-1) = (2 : Rat)⁻¹ := by
  rw [show (-1 : Int) = -((1 : Nat) : Int) by omega, pw_neg, pw_natCast]; norm_cast

private theorem rat_two_mul_pw_neg_one : (2 : Rat) * pw (-1) = 1 := by
  rw [rat_pw_neg_one, Rat.mul_inv_cancel 2 (by decide)]

private theorem rat_1024_mul_pw_neg_ten : ((1024 : Nat) : Rat) * pw (-10) = 1 := by
  rw [show (-10 : Int) = -((10 : Nat) : Int) by omega, pw_neg, pw_natCast]
  rw [show ((1024 : Nat) : Rat) = ((2 ^ 10 : Nat) : Rat) from rfl]
  exact Rat.mul_inv_cancel _ (by decide)

private theorem rat_floor_eq_of_bounds {q : Rat} {t : Int} (h1 : (t : Rat) ≤ q) (h2 : q < ((t + 1 : Int) : Rat)) :
    q.floor = t := by
  have hle := Rat.floor_le q
  have hlt := Rat.lt_floor_add_one q
  have c1 : t ≤ q.floor := by
    have : (t : Rat) < ((q.floor + 1 : Int) : Rat) := by push_cast; grind
    have : t < q.floor + 1 := by exact_mod_cast this
    omega
  have c2 : q.floor < t + 1 := by
    have : (q.floor : Rat) < ((t + 1 : Int) : Rat) := by grind
    exact_mod_cast this
  omega

private theorem rat_floor_nat_eq (m : Nat) : ((m : Rat)).floor = (m : Int) := by
  change (((m : Int) : Rat)).floor = (m : Int)
  exact Rat.floor_intCast (m : Int)

private theorem rat_div_1024_eq (n : Rat) : n / (1024 : Rat) = n * pw (-10) := by
  have h : pw (-10) = (1024 : Rat)⁻¹ := by
    rw [show (-10 : Int) = -((10 : Nat) : Int) by omega, pw_neg, pw_natCast]; rfl
  rw [h, Rat.div_def]

private theorem ofRat_dyadic_exact {m : Nat} {e : Int} (hm : m < 2 ^ 53)
    (he1 : -1074 ≤ e) (he2 : e ≤ 971) :
    (ofRat ((m : Rat) * pw e)).isFinite = true ∧
      (ofRat ((m : Rat) * pw e)).toRat = (m : Rat) * pw e := by
  have hrep : Rep binary64 ((m : Rat) * pw e) := ⟨m, e, hm, by
    simpa [Fmt.etiny, binary64] using he1, Or.inl rfl⟩
  have hlt : Rat.abs ((m : Rat) * pw e) < overflowLimit := by
    have h0 : 0 ≤ (m : Rat) * pw e :=
      Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos e))
    rw [abs_of_nonneg h0]
    have h1 : (m : Rat) ≤ 9007199254740991 := by
      exact_mod_cast Rat.natCast_le_natCast.2 (show m ≤ 9007199254740991 by omega)
    have h2 : pw e ≤ pw 971 := pw_le he2
    have h3 : (m : Rat) * pw e ≤ 9007199254740991 * pw 971 :=
      Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos e)))
        (Rat.mul_le_mul_of_nonneg_left h2 (by decide : (0 : Rat) ≤ 9007199254740991))
    have hL := pw_pos 970
    have h971 : pw 971 = 2 * pw 970 := pw_succ 970
    have hlim : overflowLimit = 18014398509481983 * pw 970 := by
      unfold overflowLimit; congr 1
    rw [hlim]; rw [h971] at h3; grind
  exact ⟨(ofRat_isFinite _).2 hlt, ofRat_exact hrep hlt⟩

private theorem ofRat_dyadic_exact_pos {m : Nat} {e : Int} (hm0 : 0 < m) (hm : m < 2 ^ 53)
    (he1 : -1074 ≤ e) (he2 : e ≤ 971) :
    (ofRat ((m : Rat) * pw e)).isFinite = true ∧
      (ofRat ((m : Rat) * pw e)).isZero = false ∧
      (ofRat ((m : Rat) * pw e)).sign = false ∧
      (ofRat ((m : Rat) * pw e)).toRat = (m : Rat) * pw e := by
  obtain ⟨hf, hv⟩ := ofRat_dyadic_exact hm he1 he2
  have hpos : 0 < (m : Rat) * pw e := Rat.mul_pos (natCast_pos' hm0) (pw_pos e)
  have hz : (ofRat ((m : Rat) * pw e)).isZero = false := by
    cases hc : (ofRat ((m : Rat) * pw e)).isZero
    · rfl
    · rw [toRat_of_isZero hc] at hv; grind
  have hs : (ofRat ((m : Rat) * pw e)).sign = false := by
    rw [toRat_of_finite hf] at hv
    cases hsn : (ofRat ((m : Rat) * pw e)).sign
    · rfl
    · simp only [hsn, ↓reduceIte] at hv
      have := mantVal_nonneg (ofRat ((m : Rat) * pw e))
      grind
  exact ⟨hf, hz, hs, hv⟩

private theorem ofInt_exact_nat {m : Nat} (hm : m < 2 ^ 53) :
    (F64.ofInt m).isFinite = true ∧ (F64.ofInt m).toRat = (m : Rat) := by
  have := ofRat_dyadic_exact (m := m) (e := 0) hm (by omega) (by omega)
  simp only [pw_zero, Rat.mul_one] at this
  exact this

private theorem d1_toRat : d1.toRat = 1 := by decide +kernel
private theorem d2_facts : d2.isFinite = true ∧ d2.isZero = false ∧ d2.sign = false ∧ d2.toRat = 2 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩
private theorem dHalf_facts : dHalf.isFinite = true ∧ dHalf.toRat = mkRat 1 2 := by
  exact ⟨by decide +kernel, by decide +kernel⟩
private theorem d1024_facts : (F64.ofBits 0x4090000000000000).isFinite = true ∧
    (F64.ofBits 0x4090000000000000).isZero = false ∧
    (F64.ofBits 0x4090000000000000).sign = false ∧
    (F64.ofBits 0x4090000000000000).toRat = 1024 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩

private theorem frexp_of_dyadic {x : F64} {m : Nat} {e : Int}
    (hx : x.isFinite = true) (hs : x.sign = false) (hm0 : 0 < m)
    (hv : x.toRat = (m : Rat) * pw e) :
    (F64.frexp x).2 = e + ((Nat.log2 m + 1 : Nat) : Int) ∧
      (F64.frexp x).1.isFinite = true ∧
      (F64.frexp x).1.sign = false ∧
      (F64.frexp x).1.toRat = (m : Rat) * pw (-((Nat.log2 m + 1 : Nat) : Int)) := by
  have hz : x.isZero = false := by
    cases hc : x.isZero
    · rfl
    · rw [toRat_of_isZero hc] at hv
      have : 0 < (m : Rat) * pw e := Rat.mul_pos (natCast_pos' hm0) (pw_pos e)
      grind
  obtain ⟨hlo, hhi⟩ := frexp_exp_bounds hx hz
  rw [hv, abs_of_nonneg (Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos e)))] at hlo hhi
  have hmlo : ((2 ^ Nat.log2 m : Nat) : Rat) ≤ (m : Rat) :=
    Rat.natCast_le_natCast.2 (Nat.log2_self_le (by omega))
  have hmhi : (m : Rat) < ((2 ^ (Nat.log2 m + 1) : Nat) : Rat) :=
    Rat.natCast_lt_natCast.2 Nat.lt_log2_self
  rw [← pw_natCast] at hmlo hmhi
  have hpe := pw_pos e
  have hlo' : pw ((Nat.log2 m : Int) + e) ≤ (m : Rat) * pw e := by
    rw [pw_add]; exact Rat.mul_le_mul_of_nonneg_right hmlo (Rat.le_of_lt hpe)
  have hhi' : (m : Rat) * pw e < pw (((Nat.log2 m + 1 : Nat) : Int) + e) := by
    rw [pw_add]; exact (Rat.mul_lt_mul_right hpe).2 hmhi
  have he_eq : (F64.frexp x).2 = e + ((Nat.log2 m + 1 : Nat) : Int) := by
    have h1 : pw ((F64.frexp x).2 - 1) < pw (((Nat.log2 m + 1 : Nat) : Int) + e) := by grind
    have h2 : pw ((Nat.log2 m : Int) + e) < pw (F64.frexp x).2 := by grind
    have c1 : (F64.frexp x).2 - 1 < ((Nat.log2 m + 1 : Nat) : Int) + e := by
      apply Classical.byContradiction; intro hc
      have := pw_le (show ((Nat.log2 m + 1 : Nat) : Int) + e ≤ (F64.frexp x).2 - 1 by omega); grind
    have c2 : (Nat.log2 m : Int) + e < (F64.frexp x).2 := by
      apply Classical.byContradiction; intro hc
      have := pw_le (show (F64.frexp x).2 ≤ (Nat.log2 m : Int) + e by omega); grind
    omega
  have hlog_x : Nat.log2 x.mant + 1 ≤ 53 := by
    have := mant_lt x
    apply Classical.byContradiction; intro hc
    have h1 : 2 ^ 53 ≤ 2 ^ Nat.log2 x.mant := Nat.pow_le_pow_right (by omega) (by omega)
    have h2 := Nat.log2_self_le (show x.mant ≠ 0 by have := mant_pos_of_not_zero hz; omega)
    omega
  have hx_eq : (F64.frexp x).1 = ofRat ((x.mant : Rat) * pw (-((Nat.log2 x.mant + 1 : Nat) : Int))) := by
    have hfx : F64.frexp x = (ofRat (if x.sign then -mkRat x.mant (2 ^ (Nat.log2 x.mant + 1))
        else mkRat x.mant (2 ^ (Nat.log2 x.mant + 1))), x.lsbExp + ((Nat.log2 x.mant + 1 : Nat) : Int)) := by
      simp [F64.frexp, hx, hz]
    rw [hfx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
    congr 1; rw [Rat.mkRat_eq_div, pw_neg, pw_natCast, Rat.div_def]; rfl
  obtain ⟨hf', _, hs', hv'⟩ := ofRat_dyadic_exact_pos (m := x.mant) (e := -((Nat.log2 x.mant + 1 : Nat) : Int))
    (mant_pos_of_not_zero hz) (mant_lt x) (by omega) (by omega)
  have hxm : (x.mant : Rat) * pw x.lsbExp = (m : Rat) * pw e := by
    rw [toRat_of_finite hx, hs] at hv; simpa using hv
  have he2 : x.lsbExp + ((Nat.log2 x.mant + 1 : Nat) : Int) = e + ((Nat.log2 m + 1 : Nat) : Int) := by
    have hfx : (F64.frexp x).2 = x.lsbExp + ((Nat.log2 x.mant + 1 : Nat) : Int) := by
      simp [F64.frexp, hx, hz]
    omega
  have hveq : (x.mant : Rat) * pw (-((Nat.log2 x.mant + 1 : Nat) : Int)) =
      (m : Rat) * pw (-((Nat.log2 m + 1 : Nat) : Int)) := by
    have hpw1 : pw (-((Nat.log2 x.mant + 1 : Nat) : Int)) = pw x.lsbExp * pw (-(e + ((Nat.log2 m + 1 : Nat) : Int))) := by
      rw [← pw_add]; congr 1; omega
    have hpw2 : pw (-((Nat.log2 m + 1 : Nat) : Int)) = pw e * pw (-(e + ((Nat.log2 m + 1 : Nat) : Int))) := by
      rw [← pw_add]; congr 1; omega
    rw [hpw1, hpw2, ← Rat.mul_assoc, ← Rat.mul_assoc, hxm]
  rw [hx_eq]
  exact ⟨he_eq, hf', hs', hv'.trans hveq⟩

private theorem truncInt_of_nat_val {x : F64} {m : Nat} (hx : x.isFinite = true) (hs : x.sign = false)
    (hv : x.toRat = (m : Rat)) : x.truncInt = (m : Int) := by
  unfold F64.truncInt F64.floorInt
  simp only [hs, Bool.false_eq_true, ↓reduceIte, hv]
  exact rat_floor_nat_eq m

private theorem sub_self_eq_zero {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hv : x.toRat = y.toRat) : (F64.sub x y).isFinite = true ∧ (F64.sub x y).toRat = 0 := by
  unfold F64.sub
  have hyn : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
  rw [add_of_finite hx hyn, toRat_neg, hv]
  have h0 : y.toRat + -y.toRat = 0 := by grind
  rw [ite_eq_left h0]
  exact ⟨zero_isFinite _, zero_toRat _⟩

private theorem mul_dyadic_exact {x y : F64} {m1 m2 : Nat} {e1 e2 : Int}
    (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hv1 : x.toRat = (m1 : Rat) * pw e1) (hv2 : y.toRat = (m2 : Rat) * pw e2)
    (hm : m1 * m2 < 2 ^ 53) (he1 : -1074 ≤ e1 + e2) (he2 : e1 + e2 ≤ 971) :
    (F64.mul x y).isFinite = true ∧ (F64.mul x y).toRat = ((m1 * m2 : Nat) : Rat) * pw (e1 + e2) := by
  rw [mul_of_finite hx hy, hv1, hv2]
  have hprod : ((m1 : Rat) * pw e1) * ((m2 : Rat) * pw e2) = ((m1 * m2 : Nat) : Rat) * pw (e1 + e2) := by
    rw [pw_add, Rat.natCast_mul]; grind
  rw [hprod]
  split
  · rename_i h0
    exact ⟨zero_isFinite _, by rw [zero_toRat, h0]⟩
  · exact ofRat_dyadic_exact hm he1 he2

/-! ## 1. `float-pack2-roundtrip` -/

theorem byte_layout2 (v : Nat) (h : v < 65536) (le : Bool) : unlayout (layout 2 v le) le = v := by
  cases le <;> simp [unlayout, layout, List.range, List.range.loop] <;> omega

private theorem byte_and_0x7c (a : Nat) (_ha : a < 256) :
    (a &&& 0x7C) / 4 = (a / 4) % 32 := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [show (a &&& 0x7C) / 4 = (a &&& 0x7C) / 2 ^ 2 from rfl,
    show (a / 4) % 32 = (a / 2 ^ 2) % 2 ^ 5 from rfl,
    Nat.testBit_div_two_pow, Nat.testBit_and, Nat.testBit_mod_two_pow, Nat.testBit_div_two_pow]
  by_cases h5 : i < 5
  · have hmask : (0x7C : Nat).testBit (i + 2) = true := by
      have : ∀ j : Nat, j < 5 → (0x7C : Nat).testBit (j + 2) = true := by
        intro j hj; match j with | 0 | 1 | 2 | 3 | 4 => rfl
      exact this i h5
    simp [h5, hmask]
  · have hmask : (0x7C : Nat).testBit (i + 2) = false := Nat.testBit_lt_two_pow (by
      calc (0x7C : Nat) < 2 ^ 7 := by decide
        _ ≤ 2 ^ (i + 2) := Nat.pow_le_pow_right (by omega) (by omega))
    simp [h5, hmask]

private theorem byte_and_0x03 (a : Nat) : a &&& 0x03 = a % 4 := by
  rw [show (0x03 : Nat) = 2 ^ 2 - 1 from rfl, Nat.and_two_pow_sub_one_eq_mod]

private theorem pack2_bits_reassemble (b : Nat) (hb : b < 65536) :
    let first := b / 256
    let second := b % 256
    let sign := (first / 128) % 2 == 1
    let e0 := (first &&& 0x7C) / 4
    let f := ((first &&& 0x03) * 256) ||| second
    (f ||| (e0 * 1024) ||| ((if sign then 1 else 0) * 2 ^ 15)) = b := by
  have ha : b / 256 < 256 := by omega
  have hd : b % 256 < 256 := by omega
  have he : (b / 256 &&& 0x7C) / 4 = ((b / 256) / 4) % 32 := byte_and_0x7c _ ha
  have hf : b / 256 &&& 0x03 = (b / 256) % 4 := byte_and_0x03 _
  have hs : (if ((b / 256 / 128) % 2 == 1) then 1 else 0) = b / 32768 := by
    have hq : b / 256 / 128 = b / 32768 := by omega
    rw [hq]
    have hlt : b / 32768 < 2 := by omega
    match h : b / 32768 with
    | 0 => rfl
    | 1 => rfl
    | n + 2 => omega
  simp only [he, hf, hs]
  apply Nat.eq_of_testBit_eq; intro i
  have h1 : ((((b / 256) % 4) * 256) ||| (b % 256)) = (b % 1024) := by
    apply Nat.eq_of_testBit_eq; intro j
    rw [Nat.testBit_or, show ((b / 256) % 4) * 256 = ((b / 256) % 4) * 2 ^ 8 from rfl,
      Nat.testBit_mul_two_pow, show b % 1024 = b % 2 ^ 10 from rfl, Nat.testBit_mod_two_pow]
    by_cases h8 : j < 8
    · rw [show b % 256 = b % 2 ^ 8 from rfl, Nat.testBit_mod_two_pow]
      simp [show ¬ (8 ≤ j) by omega, h8, show j < 10 by omega]
    · by_cases h10 : j < 10
      · have hlo : (b % 256).testBit j = false := Nat.testBit_lt_two_pow (by
          calc b % 256 < 2 ^ 8 := hd
            _ ≤ 2 ^ j := Nat.pow_le_pow_right (by omega) (by omega))
        rw [show (b / 256) % 4 = (b / 2 ^ 8) % 2 ^ 2 from rfl,
          Nat.testBit_mod_two_pow, Nat.testBit_div_two_pow]
        simp [show 8 ≤ j by omega, hlo, show j - 8 < 2 by omega, h10]
      · have hlo : (b % 256).testBit j = false := Nat.testBit_lt_two_pow (by
          calc b % 256 < 2 ^ 8 := hd
            _ ≤ 2 ^ j := Nat.pow_le_pow_right (by omega) (by omega))
        rw [show (b / 256) % 4 = (b / 2 ^ 8) % 2 ^ 2 from rfl, Nat.testBit_mod_two_pow]
        simp [show ¬ (j - 8 < 2) by omega, hlo, h10]
  rw [h1, Nat.testBit_or, Nat.testBit_or,
    show (((b / 256) / 4) % 32) * 1024 = ((b / 2 ^ 10) % 2 ^ 5) * 2 ^ 10 by congr 2; omega,
    Nat.testBit_mul_two_pow,
    show (b / 32768) * 2 ^ 15 = (b / 2 ^ 15) * 2 ^ 15 from rfl,
    Nat.testBit_mul_two_pow,
    show b % 1024 = b % 2 ^ 10 from rfl, Nat.testBit_mod_two_pow]
  by_cases h10 : i < 10
  · simp [h10, show ¬ (10 ≤ i) by omega, show ¬ (15 ≤ i) by omega]
  · by_cases h15 : i < 15
    · rw [Nat.testBit_mod_two_pow, Nat.testBit_div_two_pow]
      simp [h10, show 10 ≤ i by omega, show i - 10 < 5 by omega, show ¬ (15 ≤ i) by omega]
    · rw [Nat.testBit_mod_two_pow, Nat.testBit_div_two_pow]
      simp [h10, show ¬ (i - 10 < 5) by omega, show 15 ≤ i by omega]
      show (b / 2 ^ 15).testBit (i - 15) = b.testBit i
      rw [Nat.testBit_div_two_pow, show i - 15 + 15 = i by omega]

private theorem pack2_field_bounds (b : Nat) (hb : b < 65536) :
    let first := b / 256
    let second := b % 256
    let e0 := (first &&& 0x7C) / 4
    let f := ((first &&& 0x03) * 256) ||| second
    e0 < 32 ∧ f < 1024 := by
  simp only [byte_and_0x7c _ (show b / 256 < 256 by omega), byte_and_0x03]
  refine ⟨by omega, ?_⟩
  exact Nat.or_lt_two_pow (show ((b / 256) % 4) * 256 < 2 ^ 10 by omega) (show b % 256 < 2 ^ 10 by omega)

private theorem pack2Finite_subnormal {x : F64} {f : Nat}
    (hx : x.isFinite = true) (hs : x.sign = false)
    (hf0 : 0 < f) (hf1 : f < 1024) (hv : x.toRat = (f : Rat) * pw (-24)) :
    pack2Finite x = .ok (0, f) := by
  have hk_lt : Nat.log2 f ≤ 9 := by
    apply Classical.byContradiction; intro hc
    have h1 : 2 ^ 10 ≤ 2 ^ Nat.log2 f := Nat.pow_le_pow_right (by omega) (by omega)
    have h2 : 2 ^ Nat.log2 f ≤ f := Nat.log2_self_le (by omega)
    omega
  obtain ⟨he0, hf0_fin, hf0_s, hf0_v⟩ := frexp_of_dyadic hx hs hf0 hv
  have hf1_spec := mul_dyadic_exact hf0_fin d2_facts.1 hf0_v
    (show d2.toRat = ((2 : Nat) : Rat) * pw 0 by rw [d2_facts.2.2.2, pw_zero]; simp)
    (by omega) (by omega) (by omega)
  have hf1_v : (F64.mul (F64.frexp x).1 d2).toRat = (f : Rat) * pw (-((Nat.log2 f : Nat) : Int)) := by
    rw [hf1_spec.2]
    have hp : pw (-((Nat.log2 f + 1 : Nat) : Int) + 0) = pw (-((Nat.log2 f : Nat) : Int)) * pw (-1) := by
      rw [← pw_add]; congr 1; omega
    rw [hp, Rat.natCast_mul]
    calc (f : Rat) * 2 * (pw (-((Nat.log2 f : Nat) : Int)) * pw (-1))
        = (f : Rat) * pw (-((Nat.log2 f : Nat) : Int)) * (2 * pw (-1)) := by grind
      _ = (f : Rat) * pw (-((Nat.log2 f : Nat) : Int)) := by rw [rat_two_mul_pw_neg_one, Rat.mul_one]
  have hf1_z : (F64.mul (F64.frexp x).1 d2).isZero = false := by
    cases hc : (F64.mul (F64.frexp x).1 d2).isZero
    · rfl
    · rw [toRat_of_isZero hc] at hf1_v
      have : 0 < (f : Rat) * pw (-((Nat.log2 f : Nat) : Int)) := Rat.mul_pos (natCast_pos' hf0) (pw_pos _)
      grind
  have hld_eq : F64.ldexp (F64.mul (F64.frexp x).1 d2) (14 + ((F64.frexp x).2 - 1)) =
      ofRat ((f : Rat) * pw (-10)) := by
    unfold F64.ldexp
    simp only [hf1_spec.1, hf1_z, Bool.not_true, Bool.false_eq_true, Bool.or_self, ↓reduceIte]
    have hng1 : ¬ 2200 < 14 + ((F64.frexp x).2 - 1) := by omega
    have hng2 : ¬ 14 + ((F64.frexp x).2 - 1) < -2200 := by omega
    simp only [hng1, hng2, ↓reduceIte]
    congr 1
    rw [hf1_v, dyadic_eq]
    rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul, Rat.mul_assoc, ← pw_add]
    congr 2; omega
  obtain ⟨hf2_fin, _, hf2_s, hf2_v⟩ := ofRat_dyadic_exact_pos hf0 (by omega : f < 2 ^ 53)
    (e := -10) (by omega) (by omega)
  have hf3_spec := mul_dyadic_exact hf2_fin d1024_facts.1 hf2_v
    (show (F64.ofBits 0x4090000000000000).toRat = ((1024 : Nat) : Rat) * pw 0 by
      rw [d1024_facts.2.2.2, pw_zero]; simp)
    (by omega) (by omega) (by omega)
  have hf3_v : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).toRat = (f : Rat) := by
    rw [hf3_spec.2, show (-10 : Int) + 0 = -10 by omega, Rat.natCast_mul, Rat.mul_assoc,
      rat_1024_mul_pw_neg_ten, Rat.mul_one]
  have hf3_s : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).sign = false := by
    rw [toRat_of_finite hf3_spec.1] at hf3_v
    cases hsn : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).sign
    · rfl
    · simp only [hsn, ↓reduceIte] at hf3_v
      have := mantVal_nonneg (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000))
      have : (0 : Rat) < (f : Rat) := natCast_pos' hf0
      grind
  have htr : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).truncInt.toNat = f := by
    rw [truncInt_of_nat_val hf3_spec.1 hf3_s hf3_v]; rfl
  obtain ⟨hif_fin, hif_v⟩ := ofInt_exact_nat (by omega : f < 2 ^ 53)
  obtain ⟨hd_fin, hd_v⟩ := sub_self_eq_zero hf3_spec.1 hif_fin (by rw [hf3_v, hif_v])
  unfold pack2Finite
  simp only []
  have h1 : ¬ 16 ≤ (F64.frexp x).2 - 1 := by omega
  have h2 : ¬ (F64.frexp x).2 - 1 < -25 := by omega
  have h3 : (F64.frexp x).2 - 1 < -14 := by omega
  rw [if_neg h1, if_neg h2, if_pos h3, hld_eq, htr]
  have hgt : F64.gt (F64.sub (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)) (F64.ofInt f)) dHalf = false := by
    unfold F64.gt
    rw [lt_of_finite dHalf_facts.1 hd_fin, dHalf_facts.2, hd_v, rat_half_eq]; simp; grind
  have heq : F64.eq (F64.sub (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)) (F64.ofInt f)) dHalf = false := by
    rw [eq_of_finite hd_fin dHalf_facts.1, dHalf_facts.2, hd_v, rat_half_eq]; simp; grind
  simp [hgt, heq]

private theorem pack2Finite_normal {x : F64} {e0 f : Nat}
    (hx : x.isFinite = true) (hs : x.sign = false)
    (he_lo : 1 ≤ e0) (he_hi : e0 ≤ 30) (hf1 : f < 1024)
    (hv : x.toRat = ((1024 + f : Nat) : Rat) * pw ((e0 : Int) - 25)) :
    pack2Finite x = .ok (e0, f) := by
  have hlog : Nat.log2 (1024 + f) = 10 := by
    have ha : 10 ≤ Nat.log2 (1024 + f) := (Nat.le_log2 (by omega)).2 (by omega : 2 ^ 10 ≤ 1024 + f)
    have hb : Nat.log2 (1024 + f) < 11 := (Nat.log2_lt (by omega)).2 (by omega : 1024 + f < 2 ^ 11)
    omega
  obtain ⟨he_exp, hf0_fin, hf0_s, hf0_v⟩ := frexp_of_dyadic hx hs (by omega : 0 < 1024 + f) hv
  rw [hlog] at he_exp hf0_v
  have hf1_spec := mul_dyadic_exact hf0_fin d2_facts.1 hf0_v
    (show d2.toRat = ((2 : Nat) : Rat) * pw 0 by rw [d2_facts.2.2.2, pw_zero]; simp)
    (by omega) (by omega) (by omega)
  have hf1_v : (F64.mul (F64.frexp x).1 d2).toRat = ((1024 + f : Nat) : Rat) * pw (-10) := by
    rw [hf1_spec.2]
    have hp : pw (-((10 + 1 : Nat) : Int) + 0) = pw (-10) * pw (-1) := by
      rw [← pw_add]; congr 1
    rw [hp, Rat.natCast_mul]
    calc ((1024 + f : Nat) : Rat) * 2 * (pw (-10) * pw (-1))
        = ((1024 + f : Nat) : Rat) * pw (-10) * (2 * pw (-1)) := by grind
      _ = ((1024 + f : Nat) : Rat) * pw (-10) := by rw [rat_two_mul_pw_neg_one, Rat.mul_one]
  have hf2_eq : F64.sub (F64.mul (F64.frexp x).1 d2) d1 = ofRat ((f : Rat) * pw (-10)) := by
    unfold F64.sub
    have hd1n : d1.neg.isFinite = true := by decide +kernel
    have hd1v : d1.neg.toRat = -1 := by decide +kernel
    rw [add_of_finite hf1_spec.1 hd1n, hf1_v, hd1v]
    have hsub : ((1024 + f : Nat) : Rat) * pw (-10) + -1 = (f : Rat) * pw (-10) := by
      rw [Rat.natCast_add, Rat.add_mul, rat_1024_mul_pw_neg_ten]; grind
    rw [hsub]
    by_cases hfz : f = 0
    · subst hfz
      have : ((0 : Nat) : Rat) * pw (-10) = 0 := by simp
      simp only [this, ↓reduceIte]
      have : (F64.mul (F64.frexp x).1 d2).sign = false := by
        rw [toRat_of_finite hf1_spec.1] at hf1_v
        cases hsn : (F64.mul (F64.frexp x).1 d2).sign
        · rfl
        · simp only [hsn, ↓reduceIte] at hf1_v
          have := mantVal_nonneg (F64.mul (F64.frexp x).1 d2)
          have hpos : (0 : Rat) < ((1024 + 0 : Nat) : Rat) * pw (-10) :=
            Rat.mul_pos (natCast_pos' (by omega)) (pw_pos (-10))
          grind
      rw [this]; simp only [Bool.false_and]
      exact (ofRat_zero).symm
    · have hne : (f : Rat) * pw (-10) ≠ 0 := by
        have := Rat.mul_pos (natCast_pos' (show 0 < f by omega)) (pw_pos (-10)); grind
      rw [if_neg hne]
  obtain ⟨hf2_fin, hf2_v⟩ := ofRat_dyadic_exact (m := f) (e := -10) (by omega) (by omega) (by omega)
  have hf3_spec := mul_dyadic_exact hf2_fin d1024_facts.1 hf2_v
    (show (F64.ofBits 0x4090000000000000).toRat = ((1024 : Nat) : Rat) * pw 0 by
      rw [d1024_facts.2.2.2, pw_zero]; simp)
    (by omega) (by omega) (by omega)
  have hf3_v : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).toRat = (f : Rat) := by
    rw [hf3_spec.2, show (-10 : Int) + 0 = -10 by omega, Rat.natCast_mul, Rat.mul_assoc,
      rat_1024_mul_pw_neg_ten, Rat.mul_one]
  have hf3_s : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).sign = false ∨ f = 0 := by
    by_cases hfz : f = 0
    · right; exact hfz
    · left
      rw [toRat_of_finite hf3_spec.1] at hf3_v
      cases hsn : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).sign
      · rfl
      · simp only [hsn, ↓reduceIte] at hf3_v
        have := mantVal_nonneg (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000))
        have : (0 : Rat) < (f : Rat) := natCast_pos' (by omega)
        grind
  have htr : (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).truncInt.toNat = f := by
    rcases hf3_s with hs' | hfz
    · rw [truncInt_of_nat_val hf3_spec.1 hs' hf3_v]; rfl
    · subst hfz
      have h0 : (F64.mul (ofRat (((0 : Nat) : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)).toRat = 0 := by
        simpa using hf3_v
      unfold F64.truncInt F64.floorInt F64.ceilInt
      rw [h0]
      have hf0' : Rat.floor (0 : Rat) = 0 := Rat.floor_intCast 0
      have hc0' : Rat.ceil (0 : Rat) = 0 := Rat.ceil_intCast 0
      rw [hf0', hc0']; split <;> rfl
  obtain ⟨hif_fin, hif_v⟩ := ofInt_exact_nat (by omega : f < 2 ^ 53)
  obtain ⟨hd_fin, hd_v⟩ := sub_self_eq_zero hf3_spec.1 hif_fin (by rw [hf3_v, hif_v])
  unfold pack2Finite
  simp only []
  have h1 : ¬ 16 ≤ (F64.frexp x).2 - 1 := by omega
  have h2 : ¬ (F64.frexp x).2 - 1 < -25 := by omega
  have h3 : ¬ (F64.frexp x).2 - 1 < -14 := by omega
  rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, hf2_eq, htr]
  have hgt : F64.gt (F64.sub (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)) (F64.ofInt f)) dHalf = false := by
    unfold F64.gt
    rw [lt_of_finite dHalf_facts.1 hd_fin, dHalf_facts.2, hd_v, rat_half_eq]; simp; grind
  have heq : F64.eq (F64.sub (F64.mul (ofRat ((f : Rat) * pw (-10))) (F64.ofBits 0x4090000000000000)) (F64.ofInt f)) dHalf = false := by
    rw [eq_of_finite hd_fin dHalf_facts.1, dHalf_facts.2, hd_v, rat_half_eq]; simp; grind
  have he2 : ((F64.frexp x).2 - 1 + 15).toNat = e0 := by omega
  simp [hgt, heq, he2]

theorem pack2RoundTrip_proven : Pack2RoundTrip := by
  intro b hb le
  have hre := pack2_bits_reassemble b hb
  obtain ⟨he_lt, hf_lt⟩ := pack2_field_bounds b hb
  unfold PyFloat_Unpack2
  rw [byte_layout2 b hb le]
  simp only [] at hre he_lt hf_lt ⊢
  generalize b / 256 = first at hre he_lt hf_lt ⊢
  generalize b % 256 = second at hre he_lt hf_lt ⊢
  generalize ((first / 128) % 2 == 1) = sign at hre ⊢
  generalize (first &&& 0x7C) / 4 = e0 at hre he_lt ⊢
  generalize ((first &&& 0x03) * 256) ||| second = f at hre hf_lt ⊢
  by_cases he31 : e0 = 31
  · subst he31
    simp only [show (31 == 0x1f) = true from rfl, ↓reduceIte]
    by_cases hf0 : f = 0
    · subst hf0
      simp only [beq_self_eq_true, ↓reduceIte]
      unfold PyFloat_Pack2
      have h1 : (F64.inf sign).isZero = false := by cases sign <;> decide +kernel
      have h2 : (F64.inf sign).isInf = true := by cases sign <;> decide +kernel
      have h3 : F64.lt (F64.inf sign) d0 = sign := by cases sign <;> decide +kernel
      simp only [h1, h2, h3, Bool.false_eq_true, ↓reduceIte]
      exact congrArg (fun v => Except.ok (layout 2 v le)) hre
    · have hfb : (f == 0) = false := by simp [hf0]
      simp only [hfb, Bool.false_eq_true, ↓reduceIte]
      let n := (if sign then 0xfff0000000000000 else 0x7ff0000000000000) + f * 2 ^ 42
      change PyFloat_Pack2 (F64.ofBits n) le = Except.ok (layout 2 b le)
      have hn_lt : n < 2 ^ 64 := by cases sign <;> dsimp [n] <;> omega
      have hbits : (F64.ofBits n).bits = n := bits_ofBits_of_lt hn_lt
      have hbexp : (F64.ofBits n).bexp = 2047 := by
        unfold F64.bexp; rw [hbits]; cases sign <;> dsimp [n] <;> omega
      have hfrac : (F64.ofBits n).frac = f * 2 ^ 42 := by
        unfold F64.frac; rw [hbits]; cases sign <;> dsimp [n] <;> omega
      have hsign : (F64.ofBits n).sign = sign := by
        unfold F64.sign; rw [hbits]; cases sign <;> dsimp [n] <;> simp <;> omega
      have hz : (F64.ofBits n).isZero = false := by unfold F64.isZero; rw [hbexp]; rfl
      have hi : (F64.ofBits n).isInf = false := by
        unfold F64.isInf; rw [hbexp, hfrac]; simp; omega
      have hnan : (F64.ofBits n).isNaN = true := by
        unfold F64.isNaN; rw [hbexp, hfrac]; simp; omega
      have hpay : (n &&& 0xffc0000000000) / 2 ^ 42 = f := by
        have hmask : ∀ s : Bool, ∀ g : Nat, g < 1024 →
            (((if s then 0xfff0000000000000 else 0x7ff0000000000000) + g * 2 ^ 42) &&& 0xffc0000000000) / 2 ^ 42 = g := by
          intro s g hg
          have hpow : (if s then 0xfff0000000000000 else 0x7ff0000000000000) + g * 2 ^ 42 =
              ((if s then 0xfff else 0x7ff) * 2 ^ 10 + g) * 2 ^ 42 := by
            cases s <;> simp <;> omega
          rw [hpow, show (0xffc0000000000 : Nat) = 0x3ff * 2 ^ 42 from rfl]
          apply Nat.eq_of_testBit_eq; intro i
          rw [Nat.testBit_div_two_pow, Nat.testBit_and, Nat.testBit_mul_two_pow, Nat.testBit_mul_two_pow]
          simp only [show 42 ≤ i + 42 by omega, decide_true, Bool.true_and, Nat.add_sub_cancel]
          by_cases h10 : i < 10
          · have hm1 : (0x3ff : Nat).testBit i = true := by
              have : ∀ j : Nat, j < 10 → (0x3ff : Nat).testBit j = true := by
                intro j hj; match j with | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 => rfl
              exact this i h10
            simp only [hm1, Bool.and_true]
            have hmod : (((if s then 0xfff else 0x7ff) * 2 ^ 10 + g) % 2 ^ 10) = g := by omega
            have htb := congrArg (fun x => x.testBit i) hmod
            rw [Nat.testBit_mod_two_pow] at htb
            simpa [h10] using htb
          · have hm0 : (0x3ff : Nat).testBit i = false := Nat.testBit_lt_two_pow (by
              calc (0x3ff : Nat) < 2 ^ 10 := by decide
                _ ≤ 2 ^ i := Nat.pow_le_pow_right (by omega) (by omega))
            have hg0 : g.testBit i = false := Nat.testBit_lt_two_pow (by
              calc g < 2 ^ 10 := hg
                _ ≤ 2 ^ i := Nat.pow_le_pow_right (by omega) (by omega))
            simp [hm0, hg0]
        exact hmask sign f hf_lt
      unfold PyFloat_Pack2
      simp only [hz, hi, hnan, hsign, hbits, hpay, hfb, Bool.false_eq_true, ↓reduceIte]
      exact congrArg (fun v => Except.ok (layout 2 v le)) hre
  · have heb : (e0 == 0x1f) = false := by simp; omega
    simp only [heb, Bool.false_eq_true, ↓reduceIte]
    obtain ⟨hif_fin, hif_v⟩ := ofInt_exact_nat (by omega : f < 2 ^ 53)
    have hx0_spec : (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)).isFinite = true ∧
        (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)).toRat = (f : Rat) * pw (-10) := by
      rw [div_of_finite hif_fin d1024_facts.1 d1024_facts.2.1, hif_v, d1024_facts.2.2.2, rat_div_1024_eq]
      split
      · rename_i h0; exact ⟨zero_isFinite _, by rw [zero_toRat, h0]⟩
      · exact ofRat_dyadic_exact (by omega) (by omega) (by omega)
    by_cases he0 : e0 = 0
    · subst he0
      simp only [beq_self_eq_true, ↓reduceIte]
      by_cases hf0 : f = 0
      · subst hf0
        have hx0_z : (F64.div (F64.ofInt 0) (F64.ofBits 0x4090000000000000)).isZero = true :=
          (isZero_iff_toRat hx0_spec.1).2 (by rw [hx0_spec.2]; simp)
        have hld_z : (F64.ldexp (F64.div (F64.ofInt 0) (F64.ofBits 0x4090000000000000)) (-14)).isZero = true := by
          unfold F64.ldexp; simp [hx0_z]
        have hld_s : (F64.ldexp (F64.div (F64.ofInt 0) (F64.ofBits 0x4090000000000000)) (-14)).sign = false := by
          unfold F64.ldexp
          simp only [hx0_z, Bool.or_true, ↓reduceIte]
          rw [show F64.div (F64.ofInt 0) (F64.ofBits 0x4090000000000000) = zero false by decide +kernel]
          rfl
        have hfin : (if sign then (F64.ldexp (F64.div (F64.ofInt ((0 : Nat) : Int)) (F64.ofBits 0x4090000000000000)) (-14)).neg
            else F64.ldexp (F64.div (F64.ofInt ((0 : Nat) : Int)) (F64.ofBits 0x4090000000000000)) (-14)) = zero sign := by
          cases sign
          · simp only [Bool.false_eq_true, ↓reduceIte]
            exact (eq_zero_of_isZero hld_z).trans (by rw [hld_s])
          · simp only [↓reduceIte]
            have hz' : (F64.ldexp (F64.div (F64.ofInt 0) (F64.ofBits 0x4090000000000000)) (-14)).neg.isZero = true := by
              rw [neg_isZero]; exact hld_z
            have hs' : (F64.ldexp (F64.div (F64.ofInt 0) (F64.ofBits 0x4090000000000000)) (-14)).neg.sign = true := by
              rw [(neg_fields _).1, hld_s]; rfl
            exact (eq_zero_of_isZero hz').trans (by rw [hs'])
        rw [hfin]; unfold PyFloat_Pack2
        simp only [zero_isZero, zero_sign, ↓reduceIte]
        exact congrArg (fun v => Except.ok (layout 2 v le)) hre
      · have hfp : 0 < f := by omega
        have hx0_z : (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)).isZero = false := by
          cases hc : (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)).isZero
          · rfl
          · rw [toRat_of_isZero hc] at hx0_spec
            have := Rat.mul_pos (natCast_pos' hfp) (pw_pos (-10)); grind
        let x2 := F64.ldexp (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)) (-14)
        have hx2_eq : x2 = ofRat ((f : Rat) * pw (-24)) := by
          show F64.ldexp _ _ = _
          unfold F64.ldexp
          simp only [hx0_spec.1, hx0_z, Bool.not_true, Bool.false_eq_true, Bool.or_self, ↓reduceIte]
          simp only [show ¬ (2200 < (-14 : Int)) by omega, show ¬ ((-14 : Int) < -2200) by omega, ↓reduceIte]
          congr 1; rw [hx0_spec.2, dyadic_eq]
          rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul, Rat.mul_assoc, ← pw_add]
          congr 2
        obtain ⟨hx2_fin, hx2_z, hx2_s, hx2_v⟩ := ofRat_dyadic_exact_pos hfp (by omega : f < 2 ^ 53)
          (e := -24) (by omega) (by omega)
        rw [← hx2_eq] at hx2_fin hx2_z hx2_s hx2_v
        have hlt : F64.lt (if sign then x2.neg else x2) d0 = sign := by
          cases hs : sign
          · simp only [Bool.false_eq_true, ↓reduceIte]
            exact not_lt_d0_of_pos hx2_fin hx2_s
          · simp only [↓reduceIte]
            exact lt_d0_of_neg (by rw [neg_isFinite]; exact hx2_fin)
              (by rw [(neg_fields x2).1, hx2_s]; rfl) (by rw [neg_isZero]; exact hx2_z)
        have hx_z : (if sign then x2.neg else x2).isZero = false := by
          cases sign <;> simp [hx2_z, neg_isZero]
        have hx_i : (if sign then x2.neg else x2).isInf = false := by
          cases sign <;> simp [isInf_false_of_finite hx2_fin, neg_isInf]
        have hx_n : (if sign then x2.neg else x2).isNaN = false := by
          cases sign <;> simp [isNaN_false_of_finite hx2_fin, neg_isNaN]
        have hpos : (if sign then (if sign then x2.neg else x2).neg else (if sign then x2.neg else x2)) = x2 := by
          cases sign <;> simp [neg_neg]
        change PyFloat_Pack2 (if sign then x2.neg else x2) le = Except.ok (layout 2 b le)
        unfold PyFloat_Pack2
        simp only [hx_z, hx_i, hx_n, hlt, hpos, Bool.false_eq_true, ↓reduceIte,
          pack2Finite_subnormal hx2_fin hx2_s hfp hf_lt hx2_v]
        exact congrArg (fun v => Except.ok (layout 2 v le)) hre
    · have he0b : (e0 == 0) = false := by simp [he0]
      simp only [he0b, Bool.false_eq_true, ↓reduceIte]
      have hx1_spec : (F64.add (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)) d1).isFinite = true ∧
          (F64.add (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)) d1).toRat =
            ((1024 + f : Nat) : Rat) * pw (-10) := by
        rw [add_of_finite hx0_spec.1 d1_facts.2.2.1, hx0_spec.2, d1_toRat]
        have hsum : (f : Rat) * pw (-10) + 1 = ((1024 + f : Nat) : Rat) * pw (-10) := by
          rw [Rat.natCast_add, Rat.add_mul, rat_1024_mul_pw_neg_ten]; grind
        have hpos : 0 < ((1024 + f : Nat) : Rat) * pw (-10) := Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
        have hne : (f : Rat) * pw (-10) + 1 ≠ 0 := by rw [hsum]; grind
        rw [ite_eq_right hne, hsum]
        exact ofRat_dyadic_exact (by omega) (by omega) (by omega)
      have hx1_z : (F64.add (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)) d1).isZero = false := by
        cases hc : (F64.add (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)) d1).isZero
        · rfl
        · rw [toRat_of_isZero hc] at hx1_spec
          have := Rat.mul_pos (natCast_pos' (show 0 < 1024 + f by omega)) (pw_pos (-10)); grind
      let x2 := F64.ldexp (F64.add (F64.div (F64.ofInt f) (F64.ofBits 0x4090000000000000)) d1) ((e0 : Int) - 15)
      have hx2_eq : x2 = ofRat (((1024 + f : Nat) : Rat) * pw ((e0 : Int) - 25)) := by
        show F64.ldexp _ _ = _
        unfold F64.ldexp
        simp only [hx1_spec.1, hx1_z, Bool.not_true, Bool.false_eq_true, Bool.or_self, ↓reduceIte]
        simp only [show ¬ (2200 < (e0 : Int) - 15) by omega,
          show ¬ ((e0 : Int) - 15 < -2200) by omega, ↓reduceIte]
        congr 1; rw [hx1_spec.2, dyadic_eq]
        rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul, Rat.mul_assoc, ← pw_add]
        congr 2; omega
      obtain ⟨hx2_fin, hx2_z, hx2_s, hx2_v⟩ := ofRat_dyadic_exact_pos (m := 1024 + f) (e := (e0 : Int) - 25)
        (by omega) (by omega) (by omega) (by omega)
      rw [← hx2_eq] at hx2_fin hx2_z hx2_s hx2_v
      have hx_z : (if sign then x2.neg else x2).isZero = false := by
        cases sign <;> simp [hx2_z, neg_isZero]
      have hx_i : (if sign then x2.neg else x2).isInf = false := by
        cases sign <;> simp [isInf_false_of_finite hx2_fin, neg_isInf]
      have hx_n : (if sign then x2.neg else x2).isNaN = false := by
        cases sign <;> simp [isNaN_false_of_finite hx2_fin, neg_isNaN]
      have hlt : F64.lt (if sign then x2.neg else x2) d0 = sign := by
        cases hs : sign
        · simp only [Bool.false_eq_true, ↓reduceIte]
          exact not_lt_d0_of_pos hx2_fin hx2_s
        · simp only [↓reduceIte]
          exact lt_d0_of_neg (by rw [neg_isFinite]; exact hx2_fin)
            (by rw [(neg_fields x2).1, hx2_s]; rfl) (by rw [neg_isZero]; exact hx2_z)
      have hpos : (if sign then (if sign then x2.neg else x2).neg else (if sign then x2.neg else x2)) = x2 := by
        cases sign <;> simp [neg_neg]
      change PyFloat_Pack2 (if sign then x2.neg else x2) le = Except.ok (layout 2 b le)
      unfold PyFloat_Pack2
      simp only [hx_z, hx_i, hx_n, hlt, hpos, Bool.false_eq_true, ↓reduceIte,
        pack2Finite_normal hx2_fin hx2_s (by omega) (by omega) hf_lt hx2_v]
      exact congrArg (fun v => Except.ok (layout 2 v le)) hre

/-! ## 2. `float-round-half-even` -/

private theorem ofRat_neg_eq (q : Rat) (hq : q ≠ 0) : ofRat (-q) = (ofRat q).neg := by
  have hnq : -q ≠ 0 := by grind
  obtain ⟨hn, hd, _⟩ := natAbs_div_den hq
  unfold ofRat
  simp only [hq, hnq, ↓reduceIte]
  have hnum : (-q).num.natAbs = q.num.natAbs := by rw [Rat.neg_num, Int.natAbs_neg]
  have hden : (-q).den = q.den := Rat.neg_den q
  rw [hnum, hden]
  have hsign : decide (-q < 0) = !decide (q < 0) := by
    by_cases h : q < 0
    · have : ¬ (-q < 0) := by grind
      simp [h, this]
    · have : -q < 0 := by grind
      simp [h, this]
  cases hr : roundPos binary64 q.num.natAbs q.den with
  | none =>
    show ofBits (binary64.encode (decide (-q < 0)) none) = (ofBits (binary64.encode (decide (q < 0)) none)).neg
    rw [encode_none, encode_none, hsign]
    cases decide (q < 0) <;> decide +kernel
  | some p =>
    obtain ⟨m, e⟩ := p
    obtain ⟨h1, h2, h3, h4, _, _⟩ := roundPos_some binary64 (by decide) hn hd hr
    have h1' : m < 2 ^ 53 := h1
    have h2' : -1074 ≤ e := by simpa [Fmt.etiny, binary64] using h2
    have h3' : 2 ^ 52 ≤ m ∨ e = -1074 := by simpa [Fmt.etiny, binary64] using h3
    have h4' : e ≤ 971 := by simp [binary64] at h4; omega
    show ofBits (binary64.encode (decide (-q < 0)) (some (m, e))) =
      (ofBits (binary64.encode (decide (q < 0)) (some (m, e)))).neg
    rw [encode_some, encode_some, hsign]
    let v := (if m < 2 ^ 52 then m else (e + 1075).toNat * 2 ^ 52 + (m - 2 ^ 52))
    have hv_lt : v < 2 ^ 63 := by
      simp only [v]; split
      · omega
      · have he_hi : (e + 1075).toNat ≤ 2046 := by omega
        omega
    have henc_neg : ∀ (s : Bool) (w : Nat), w < 2 ^ 63 →
        (ofBits ((if !s then 2 ^ 63 else 0) + w)) = (ofBits ((if s then 2 ^ 63 else 0) + w)).neg := by
      intro s w hw
      have h3 : w < 2 ^ 64 := Nat.lt_trans hw (by decide)
      have h4 : 2 ^ 63 + w < 2 ^ 64 := by
        rw [show (2 ^ 64 : Nat) = 2 ^ 63 + 2 ^ 63 from rfl]; exact Nat.add_lt_add_left hw _
      apply F64.ext
      cases s
      · simp only [Bool.not_false, Bool.false_eq_true, ↓reduceIte, Nat.zero_add]
        unfold F64.neg
        rw [bits_ofBits_of_lt h3, ite_eq_right (Nat.not_le.2 hw), Nat.add_comm w (2 ^ 63),
          bits_ofBits_of_lt h4]
      · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Nat.zero_add]
        unfold F64.neg
        rw [bits_ofBits_of_lt h3, bits_ofBits_of_lt h4, ite_eq_left (Nat.le_add_right _ _),
          Nat.add_sub_cancel_left, bits_ofBits_of_lt h3]
    exact henc_neg (decide (q < 0)) v hv_lt

private theorem ofIntS_exact (s : Bool) {n : Int} (hn : n.natAbs < 2 ^ 53) :
    (ofIntS s n).isFinite = true ∧ (ofIntS s n).toRat = (n : Rat) := by
  unfold ofIntS
  split
  · rename_i h0
    subst h0
    exact ⟨zero_isFinite _, by rw [zero_toRat]; rfl⟩
  · have hrep : Rep binary64 (n : Rat) := by
      refine ⟨n.natAbs, 0, hn, by decide, ?_⟩
      simp only [pw_zero, Rat.mul_one]
      by_cases hneg : n < 0
      · right
        have h1 : (n : Rat) = ((-(n.natAbs : Int)) : Rat) :=
          congrArg (fun k : Int => (k : Rat)) (show n = -(n.natAbs : Int) by omega)
        rw [h1]; push_cast; rfl
      · left
        have h1 : (n : Rat) = (((n.natAbs : Nat) : Int) : Rat) :=
          congrArg (fun k : Int => (k : Rat)) (show n = (n.natAbs : Int) by omega)
        exact h1
    have hlt : Rat.abs (n : Rat) < overflowLimit := by
      have h1 : (n.natAbs : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 hn
      have h2 : ((2 ^ 53 : Nat) : Rat) < overflowLimit := by
        unfold overflowLimit; have := pw_le (show (0 : Int) ≤ 970 by omega); grind
      have hab : Rat.abs (n : Rat) = (n.natAbs : Rat) := by
        by_cases hneg : n < 0
        · rw [abs_of_nonpos (show (n : Rat) ≤ 0 by exact_mod_cast (show n ≤ 0 by omega))]
          exact_mod_cast (show -n = (n.natAbs : Int) by omega)
        · rw [abs_of_nonneg (show (0 : Rat) ≤ (n : Rat) by exact_mod_cast (show 0 ≤ n by omega))]
          exact_mod_cast (show n = (n.natAbs : Int) by omega)
      grind
    exact ⟨(ofRat_isFinite _).2 hlt, ofRat_exact hrep hlt⟩

private theorem round_half_even_aux_pos {x : F64} (hx : x.isFinite = true) (hz : x.isZero = false)
    (hs : x.sign = false) :
    ∃ n : Int, float_round_int x = .ok n ∧
      Rat.abs (x.toRat - n) ≤ 1 / 2 ∧ (Rat.abs (x.toRat - n) = 1 / 2 → n % 2 = 0) := by
  have hx0 : 0 ≤ x.toRat := by rw [toRat_of_finite hx, hs]; simpa using mantVal_nonneg x
  by_cases hbig : ((2 ^ 52 : Nat) : Rat) ≤ x.toRat
  · have hint : ∃ t : Int, x.toRat = t := by
      rcases int_or_small hx with h | h
      · exact h
      · rw [abs_of_nonneg hx0] at h; grind
    obtain ⟨t, ht⟩ := hint
    have hfl : (x.toRat + mkRat 1 2).floor = t := by
      rw [ht, rat_half_eq]
      exact rat_floor_eq_of_bounds (by grind) (by push_cast; grind)
    have hro : F64.roundAway x = x := by
      unfold F64.roundAway
      simp only [isNaN_false_of_finite hx, hx, hz, hs, Bool.not_true, Bool.false_eq_true,
        Bool.or_self, ↓reduceIte, hfl]
      unfold ofIntS
      have ht0 : t ≠ 0 := by
        intro hc; subst hc; rw [ht] at hbig; have : (0 : Rat) < ((2 ^ 52 : Nat) : Rat) := by decide
        grind
      rw [ite_eq_right ht0]
      show ofRat (t : Rat) = x
      rw [← ht]
      exact ofRat_toRat hx hz
    obtain ⟨hd_fin, hd_v⟩ := sub_self_eq_zero hx hx rfl
    have habs_v : (F64.sub x x).abs.toRat = 0 := by
      unfold F64.abs; split
      · rw [toRat_neg, hd_v]; rfl
      · exact hd_v
    have habs_fin : (F64.sub x x).abs.isFinite = true := by
      unfold F64.abs; split
      · rw [neg_isFinite]; exact hd_fin
      · exact hd_fin
    have heq : F64.eq (F64.sub x x).abs dHalf = false := by
      rw [eq_of_finite habs_fin dHalf_facts.1, dHalf_facts.2, habs_v, rat_half_eq]; simp; grind
    refine ⟨x.truncInt, ?_, ?_, ?_⟩
    · simp [float_round_int, hro, heq, PyLong_FromDouble, isInf_false_of_finite hx,
        isNaN_false_of_finite hx]
    · have htr : x.truncInt = t := by
        unfold F64.truncInt F64.floorInt; simp [hs, ht]
      rw [ht, htr]; simp only [Rat.sub_self]; rw [abs_of_nonneg (a := 0) (by decide)]; grind
    · have htr : x.truncInt = t := by
        unfold F64.truncInt F64.floorInt; simp [hs, ht]
      rw [ht, htr]; simp only [Rat.sub_self]; rw [abs_of_nonneg (a := 0) (by decide)]
      intro hc; grind
  · have hsmall : x.toRat < ((2 ^ 52 : Nat) : Rat) := by grind
    let rn : Int := (x.toRat + mkRat 1 2).floor
    have hfl_lo : (rn : Rat) ≤ x.toRat + mkRat 1 2 := Rat.floor_le _
    have hfl_hi : x.toRat + mkRat 1 2 < (rn : Rat) + 1 := by
      have := Rat.lt_floor_add_one (x.toRat + mkRat 1 2)
      show x.toRat + mkRat 1 2 < ((x.toRat + mkRat 1 2).floor : Rat) + 1
      have hcast : (((x.toRat + mkRat 1 2).floor + 1 : Int) : Rat) = ((x.toRat + mkRat 1 2).floor : Rat) + 1 := by
        push_cast; rfl
      rw [← hcast]; exact this
    have hrn_lo : 0 ≤ rn := by
      have : (0 : Rat) < (rn : Rat) + 1 := by rw [rat_half_eq] at hfl_hi; grind
      have : (0 : Int) < rn + 1 := by exact_mod_cast this
      omega
    have hrn_hi : rn ≤ 2 ^ 52 := by
      have : (rn : Rat) < ((2 ^ 52 + 1 : Int) : Rat) := by rw [rat_half_eq] at hfl_lo; push_cast; grind
      have : rn < 2 ^ 52 + 1 := by exact_mod_cast this
      omega
    have hrn_abs : rn.natAbs < 2 ^ 53 := by omega
    have hro : F64.roundAway x = ofIntS false rn := by
      unfold F64.roundAway
      simp [isNaN_false_of_finite hx, hx, hz, hs, rn]
    obtain ⟨hr_fin, hr_v⟩ := ofIntS_exact false hrn_abs
    have hdiff_le : Rat.abs (x.toRat - rn) ≤ 1 / 2 := by
      rw [rat_half_eq] at hfl_lo hfl_hi
      by_cases hneg : x.toRat - rn < 0
      · rw [abs_of_nonpos (by grind)]; grind
      · rw [abs_of_nonneg (by grind)]; grind
    have hsub_exact : (F64.sub x (ofIntS false rn)).isFinite = true ∧
        (F64.sub x (ofIntS false rn)).toRat = x.toRat - rn := by
      unfold F64.sub
      have hrn' : (ofIntS false rn).neg.isFinite = true := by rw [neg_isFinite]; exact hr_fin
      rw [add_of_finite hx hrn', toRat_neg, hr_v]
      have hrw : x.toRat + -(rn : Rat) = x.toRat - rn := by grind
      rw [hrw]
      split
      · rename_i h0; exact ⟨zero_isFinite _, by rw [zero_toRat, h0]⟩
      · rename_i hne
        have hlt_ov : Rat.abs (x.toRat - rn) < overflowLimit := by
          have : (1 / 2 : Rat) < overflowLimit := by
            unfold overflowLimit; have := pw_le (show (0 : Int) ≤ 970 by omega); grind
          grind
        refine ⟨(ofRat_isFinite _).2 hlt_ov, ?_⟩
        apply ofRat_exact _ hlt_ov
        by_cases h0 : rn = 0
        · rw [h0, show ((0 : Int) : Rat) = 0 from rfl, show x.toRat - 0 = x.toRat by grind]
          exact toRat_rep hx
        · have hx_ge_half : mkRat 1 2 ≤ x.toRat := by
            have h1 : (1 : Rat) ≤ (rn : Rat) := by exact_mod_cast (show (1 : Int) ≤ rn by omega)
            rw [rat_half_eq] at hfl_lo ⊢; grind
          have hlsb_ge : -53 ≤ x.lsbExp := by
            apply Classical.byContradiction; intro hc
            have h1 : x.mant < 2 ^ 53 := mant_lt x
            have h2 : (x.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 h1
            have h3 : pw x.lsbExp ≤ pw (-54) := pw_le (by omega)
            rw [toRat_of_finite hx, hs] at hx_ge_half
            simp only [Bool.false_eq_true, ↓reduceIte] at hx_ge_half
            have h4a : (x.mant : Rat) * pw x.lsbExp < ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp :=
              (Rat.mul_lt_mul_right (pw_pos _)).2 h2
            have h4b : ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp ≤ ((2 ^ 53 : Nat) : Rat) * pw (-54) :=
              Rat.mul_le_mul_of_nonneg_left h3 (by decide)
            have h5 : ((2 ^ 53 : Nat) : Rat) * pw (-54) = mkRat 1 2 := by
              rw [← pw_natCast, ← pw_add, show ((53 : Nat) : Int) + -54 = -1 by omega, rat_pw_neg_one, rat_half_eq]
              grind
            grind
          have hrn_nat : (rn : Rat) = ((rn.toNat * 2 ^ 53 : Nat) : Rat) * pw (-53) := by
            rw [Rat.natCast_mul, ← pw_natCast, Rat.mul_assoc, ← pw_add]
            simp only [show ((53 : Nat) : Int) + -53 = 0 by omega, pw_zero, Rat.mul_one]
            exact_mod_cast (show rn = (rn.toNat : Int) by omega)
          have hxm : x.toRat = ((x.mant * 2 ^ (x.lsbExp + 53).toNat : Nat) : Rat) * pw (-53) := by
            rw [toRat_of_finite hx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
            rw [Rat.natCast_mul, ← pw_natCast, Rat.mul_assoc, ← pw_add]; congr 2; omega
          let A : Nat := x.mant * 2 ^ (x.lsbExp + 53).toNat
          let B : Nat := rn.toNat * 2 ^ 53
          let D : Nat := if B ≤ A then A - B else B - A
          have hD_eq : Rat.abs (x.toRat - rn) = (D : Rat) * pw (-53) := by
            rw [hxm, hrn_nat]
            have hsub : (A : Rat) * pw (-53) - (B : Rat) * pw (-53) = ((A : Rat) - (B : Rat)) * pw (-53) := by grind
            rw [hsub]
            by_cases hba : B ≤ A
            · have : (D : Rat) = (A : Rat) - (B : Rat) := by
                simp only [D, ite_eq_left hba]
                have hnat : ((A - B : Nat) : Rat) + (B : Rat) = (A : Rat) := by
                  rw [← Rat.natCast_add]; congr 1; omega
                grind
              have hnn : 0 ≤ ((A : Rat) - (B : Rat)) * pw (-53) :=
                Rat.mul_nonneg (by have := Rat.natCast_le_natCast.2 hba; grind) (Rat.le_of_lt (pw_pos _))
              rw [abs_of_nonneg hnn, this]
            · have hab : A ≤ B := by omega
              have : (D : Rat) = (B : Rat) - (A : Rat) := by
                simp only [D, ite_eq_right hba]
                have hnat : ((B - A : Nat) : Rat) + (A : Rat) = (B : Rat) := by
                  rw [← Rat.natCast_add]; congr 1; omega
                grind
              have hnp : ((A : Rat) - (B : Rat)) * pw (-53) ≤ 0 := by
                have h1 : (A : Rat) - (B : Rat) ≤ 0 := by have := Rat.natCast_le_natCast.2 hab; grind
                have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-53)))
                simpa using h2
              rw [abs_of_nonpos hnp, this]; grind
          have hD_lt : D < 2 ^ 53 := by
            have h1 : (D : Rat) * pw (-53) ≤ 1 / 2 := by rw [← hD_eq]; exact hdiff_le
            have h2 : (1 / 2 : Rat) = ((2 ^ 52 : Nat) : Rat) * pw (-53) := by
              rw [← pw_natCast, ← pw_add, show ((52 : Nat) : Int) + -53 = -1 by omega, rat_pw_neg_one]; grind
            rw [h2] at h1
            have h3 : (D : Rat) ≤ ((2 ^ 52 : Nat) : Rat) := by
              have hpos := pw_pos (-53)
              apply Classical.byContradiction; intro hc
              have : ((2 ^ 52 : Nat) : Rat) < (D : Rat) := by grind
              have := (Rat.mul_lt_mul_right hpos).2 this; grind
            have h4 : D ≤ 2 ^ 52 := Rat.natCast_le_natCast.1 h3
            omega
          refine ⟨D, -53, hD_lt, by decide, ?_⟩
          by_cases hneg : x.toRat - rn < 0
          · right; rw [abs_of_nonpos (by grind)] at hD_eq; grind
          · left; rw [abs_of_nonneg (by grind)] at hD_eq; exact hD_eq
    have habs_fin : (F64.sub x (ofIntS false rn)).abs.isFinite = true := by
      unfold F64.abs; split
      · rw [neg_isFinite]; exact hsub_exact.1
      · exact hsub_exact.1
    have habs_v : (F64.sub x (ofIntS false rn)).abs.toRat = Rat.abs (x.toRat - rn) := by
      unfold F64.abs; split
      · rename_i hsn
        rw [toRat_neg, hsub_exact.2]
        have hnp : x.toRat - rn ≤ 0 := by
          rw [toRat_of_finite hsub_exact.1, hsn] at hsub_exact
          simp only [↓reduceIte] at hsub_exact
          have := mantVal_nonneg (F64.sub x (ofIntS false rn)); grind
        rw [abs_of_nonpos hnp]
      · rename_i hsn
        rw [hsub_exact.2]
        have hnn : 0 ≤ x.toRat - rn := by
          rw [toRat_of_finite hsub_exact.1] at hsub_exact
          simp only [hsn, ↓reduceIte] at hsub_exact
          have := mantVal_nonneg (F64.sub x (ofIntS false rn)); grind
        rw [abs_of_nonneg hnn]
    have heq_half : F64.eq (F64.sub x (ofIntS false rn)).abs dHalf = decide (Rat.abs (x.toRat - rn) = 1 / 2) := by
      rw [eq_of_finite habs_fin dHalf_facts.1, dHalf_facts.2, habs_v, rat_half_eq]
    by_cases htie : Rat.abs (x.toRat - rn) = 1 / 2
    · have hx_eq : x.toRat = (rn - 1 : Int) + 1 / 2 := by
        rw [rat_half_eq] at hfl_lo hfl_hi
        by_cases hneg : x.toRat - rn < 0
        · rw [abs_of_nonpos (by grind)] at htie; push_cast; grind
        · rw [abs_of_nonneg (by grind)] at htie; push_cast; grind
      have hlsb_ge : -53 ≤ x.lsbExp := by
        have hx_ge_half : mkRat 1 2 ≤ x.toRat := by
          have : (1 / 2 : Rat) ≤ x.toRat := by
            by_cases hr0 : rn = 0
            · rw [hr0] at hx_eq; simp at hx_eq; grind
            · have : (1 : Rat) ≤ (rn : Rat) := by exact_mod_cast (show (1 : Int) ≤ rn by omega)
              rw [hx_eq]; push_cast; grind
          rw [rat_half_eq]; exact this
        apply Classical.byContradiction; intro hc
        have h1 : (x.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (mant_lt x)
        have h2 : pw x.lsbExp ≤ pw (-54) := pw_le (by omega)
        rw [toRat_of_finite hx, hs] at hx_ge_half
        simp only [Bool.false_eq_true, ↓reduceIte] at hx_ge_half
        have h3a : (x.mant : Rat) * pw x.lsbExp < ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp :=
          (Rat.mul_lt_mul_right (pw_pos _)).2 h1
        have h3b : ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp ≤ ((2 ^ 53 : Nat) : Rat) * pw (-54) :=
          Rat.mul_le_mul_of_nonneg_left h2 (by decide)
        have h4 : ((2 ^ 53 : Nat) : Rat) * pw (-54) = mkRat 1 2 := by
          rw [← pw_natCast, ← pw_add, show ((53 : Nat) : Int) + -54 = -1 by omega, rat_pw_neg_one, rat_half_eq]
          grind
        grind
      have hdiv_spec : (F64.div x d2).isFinite = true ∧ (F64.div x d2).sign = false ∧
          (F64.div x d2).toRat = x.toRat / 2 := by
        rw [div_of_finite hx d2_facts.1 d2_facts.2.1, d2_facts.2.2.2]
        have hq : x.toRat / 2 = (x.mant : Rat) * pw (x.lsbExp - 1) := by
          rw [toRat_of_finite hx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
          have : pw (x.lsbExp - 1) = pw x.lsbExp * pw (-1) := by rw [← pw_add]; congr 1
          rw [Rat.div_def, ← rat_pw_neg_one]; grind
        have hne : x.toRat / 2 ≠ 0 := by rw [hq]; have := Rat.mul_pos (natCast_pos' (mant_pos_of_not_zero hz)) (pw_pos (x.lsbExp - 1)); grind
        rw [ite_eq_right hne, hq]
        obtain ⟨hf', _, hs', hv'⟩ := ofRat_dyadic_exact_pos (m := x.mant) (e := x.lsbExp - 1)
          (mant_pos_of_not_zero hz) (mant_lt x) (by omega) (by have := lsbExp_le x hx; omega)
        exact ⟨hf', hs', hv'⟩
      let q : Int := rn / 2
      have hq_fl : ((F64.div x d2).toRat + mkRat 1 2).floor = q := by
        rw [hdiv_spec.2.2, hx_eq, rat_half_eq]
        have hmod : rn % 2 = 0 ∨ rn % 2 = 1 := by omega
        apply rat_floor_eq_of_bounds
        · rcases hmod with hm0 | hm1
          · rw [show rn = 2 * q by omega]; push_cast; grind
          · rw [show rn = 2 * q + 1 by omega]; push_cast; grind
        · rcases hmod with hm0 | hm1
          · rw [show rn = 2 * q by omega]; push_cast; grind
          · rw [show rn = 2 * q + 1 by omega]; push_cast; grind
      have hdiv_nz : (F64.div x d2).isZero = false := by
        cases hc : (F64.div x d2).isZero
        · rfl
        · rw [toRat_of_isZero hc] at hdiv_spec
          have : 0 < x.toRat := by
            rw [hx_eq]
            have : 1 ≤ rn := by
              apply Classical.byContradiction; intro hc'; have : rn = 0 := by omega
              rw [this] at hx_eq; simp at hx_eq; grind
            have : (1 : Rat) ≤ (rn : Rat) := by exact_mod_cast this
            push_cast; grind
          grind
      have hro2 : F64.roundAway (F64.div x d2) = ofIntS false q := by
        unfold F64.roundAway
        simp [isNaN_false_of_finite hdiv_spec.1, hdiv_spec.1, hdiv_nz, hdiv_spec.2.1, hq_fl]
      obtain ⟨hq_fin, hq_v⟩ := ofIntS_exact false (n := q) (by omega)
      have hmul_spec : (F64.mul d2 (ofIntS false q)).isFinite = true ∧
          (F64.mul d2 (ofIntS false q)).toRat = ((2 * q : Int) : Rat) := by
        have h1 : d2.toRat = ((2 : Nat) : Rat) * pw 0 := by rw [d2_facts.2.2.2, pw_zero]; simp
        have h2 : (ofIntS false q).toRat = ((q.toNat : Nat) : Rat) * pw 0 := by
          rw [hq_v, pw_zero, Rat.mul_one]; exact_mod_cast (show q = (q.toNat : Int) by omega)
        obtain ⟨hf', hv'⟩ := mul_dyadic_exact d2_facts.1 hq_fin h1 h2 (by omega) (by omega) (by omega)
        refine ⟨hf', hv'.trans ?_⟩
        rw [show (0 : Int) + 0 = 0 by omega, pw_zero, Rat.mul_one]
        exact_mod_cast (show ((2 * q.toNat : Nat) : Int) = 2 * q by omega)
      have hmul_s : (F64.mul d2 (ofIntS false q)).sign = false ∨ q = 0 := by
        by_cases hqz : q = 0
        · right; exact hqz
        · left
          rw [toRat_of_finite hmul_spec.1] at hmul_spec
          cases hsn : (F64.mul d2 (ofIntS false q)).sign
          · rfl
          · simp only [hsn, ↓reduceIte] at hmul_spec
            have := mantVal_nonneg (F64.mul d2 (ofIntS false q))
            have : (0 : Rat) < ((2 * q : Int) : Rat) := by exact_mod_cast (show (0 : Int) < 2 * q by omega)
            grind
      have htr : (F64.mul d2 (ofIntS false q)).truncInt = 2 * q := by
        rcases hmul_s with hs' | hqz
        · unfold F64.truncInt F64.floorInt
          simp only [hs', Bool.false_eq_true, ↓reduceIte, hmul_spec.2, Rat.floor_intCast]
        · have hz0 : (F64.mul d2 (ofIntS false q)).toRat = 0 := by rw [hmul_spec.2, hqz]; rfl
          have ht0 : ∀ y : F64, y.toRat = 0 → y.truncInt = 0 := by
            intro y hy; unfold F64.truncInt F64.floorInt F64.ceilInt; rw [hy]
            have h1 : Rat.floor (0 : Rat) = 0 := Rat.floor_intCast 0
            have h2 : Rat.ceil (0 : Rat) = 0 := Rat.ceil_intCast 0
            rw [h1, h2]; split <;> rfl
          rw [ht0 _ hz0, hqz]; rfl
      refine ⟨2 * q, ?_, ?_, fun _ => by omega⟩
      · simp [float_round_int, hro, heq_half, htie, hro2, PyLong_FromDouble,
          isInf_false_of_finite hmul_spec.1, isNaN_false_of_finite hmul_spec.1, htr]
      · rw [hx_eq]
        have : rn = 2 * q ∨ rn = 2 * q + 1 := by omega
        rcases this with hr | hr
        · rw [hr]; push_cast
          have : (2 * (q : Rat) - 1 + 1 / 2) - 2 * (q : Rat) = -(1 / 2) := by grind
          rw [this, abs_of_nonpos (by grind)]; grind
        · rw [hr]; push_cast
          have : (2 * (q : Rat) + 1 - 1 + 1 / 2) - 2 * (q : Rat) = 1 / 2 := by grind
          rw [this, abs_of_nonneg (by grind)]; grind
    · have htr : (ofIntS false rn).truncInt = rn := by
        by_cases hrz : rn = 0
        · have hz0 : (ofIntS false rn).toRat = 0 := by rw [hr_v, hrz]; rfl
          have ht0 : ∀ y : F64, y.toRat = 0 → y.truncInt = 0 := by
            intro y hy; unfold F64.truncInt F64.floorInt F64.ceilInt; rw [hy]
            have h1 : Rat.floor (0 : Rat) = 0 := Rat.floor_intCast 0
            have h2 : Rat.ceil (0 : Rat) = 0 := Rat.ceil_intCast 0
            rw [h1, h2]; split <;> rfl
          rw [ht0 _ hz0, hrz]
        · have hs' : (ofIntS false rn).sign = false := by
            rw [toRat_of_finite hr_fin] at hr_v
            cases hsn : (ofIntS false rn).sign
            · rfl
            · simp only [hsn, ↓reduceIte] at hr_v
              have := mantVal_nonneg (ofIntS false rn)
              have : (0 : Rat) < (rn : Rat) := by exact_mod_cast (show (0 : Int) < rn by omega)
              grind
          unfold F64.truncInt F64.floorInt; simp [hs', hr_v]
      refine ⟨rn, ?_, hdiff_le, fun hc => absurd hc htie⟩
      simp [float_round_int, hro, heq_half, htie, PyLong_FromDouble,
        isInf_false_of_finite hr_fin, isNaN_false_of_finite hr_fin, htr]

private theorem roundAway_neg_fin {x : F64} (hx : x.isFinite = true) (hz : x.isZero = false)
    (hs : x.sign = false) : F64.roundAway x.neg = (F64.roundAway x).neg := by
  have hxnf : x.neg.isFinite = true := by rw [neg_isFinite]; exact hx
  have hxnz : x.neg.isZero = false := by rw [neg_isZero]; exact hz
  have hxns : x.neg.sign = true := by rw [(neg_fields x).1, hs]; rfl
  unfold F64.roundAway
  simp only [isNaN_false_of_finite hxnf, hxnf, hxnz, hxns, isNaN_false_of_finite hx, hx, hz, hs,
    toRat_neg, Rat.neg_neg, Bool.not_true, Bool.false_eq_true, Bool.or_self, ↓reduceIte]
  let m : Int := (x.toRat + mkRat 1 2).floor
  have hm_nn : 0 ≤ m := by
    have h0 : (0 : Rat) ≤ x.toRat := by rw [toRat_of_finite hx, hs]; simpa using mantVal_nonneg x
    have hlt := Rat.lt_floor_add_one (x.toRat + mkRat 1 2)
    have hcast : ((m + 1 : Int) : Rat) = (m : Rat) + 1 := by push_cast; rfl
    have hpos : (0 : Rat) < ((m + 1 : Int) : Rat) := by
      rw [hcast]
      have hlt' : x.toRat + mkRat 1 2 < (m : Rat) + 1 := by
        simpa [m, hcast] using hlt
      rw [rat_half_eq] at hlt'
      grind
    have : (0 : Int) < m + 1 := by exact_mod_cast hpos
    omega
  by_cases hm0 : m = 0
  · change ofIntS true (-m) = (ofIntS false m).neg
    rw [hm0]; unfold ofIntS; decide +kernel
  · change ofIntS true (-m) = (ofIntS false m).neg
    unfold ofIntS
    rw [ite_eq_right (show -m ≠ 0 by omega), ite_eq_right hm0]
    have hq_ne : (m : Rat) ≠ 0 := by exact_mod_cast hm0
    have hcast : ofRat ((-m : Int) : Rat) = ofRat (-(m : Rat)) :=
      congrArg ofRat (by push_cast; rfl)
    exact hcast.trans (ofRat_neg_eq (m : Rat) hq_ne)

private theorem sub_abs_neg_eq {x r : F64} (hx : x.isFinite = true) (hr : r.isFinite = true) :
    (F64.sub x.neg r.neg).abs = (F64.sub x r).abs := by
  have hxnf : x.neg.isFinite = true := by rw [neg_isFinite]; exact hx
  have hrnf : r.neg.isFinite = true := by rw [neg_isFinite]; exact hr
  have hdiff_eq : (F64.sub x.neg r.neg).isFinite = (F64.sub x r).isFinite ∧
      (F64.sub x.neg r.neg).toRat = -(F64.sub x r).toRat := by
    unfold F64.sub
    rw [neg_neg, add_of_finite hxnf hr, add_of_finite hx hrnf, toRat_neg, toRat_neg]
    have he : -x.toRat + r.toRat = -(x.toRat + -r.toRat) := by grind
    rw [he]
    split
    · rename_i h0
      have : x.toRat + -r.toRat = 0 := by grind
      rw [ite_eq_left this]; exact ⟨by simp [zero_isFinite], by simp [zero_toRat]⟩
    · rename_i hne
      have : x.toRat + -r.toRat ≠ 0 := by grind
      rw [ite_eq_right this, ofRat_neg_eq _ this]
      exact ⟨neg_isFinite _, toRat_neg _⟩
  by_cases hfin : (F64.sub x r).isFinite = true
  · have hfin' : (F64.sub x.neg r.neg).isFinite = true := by rw [hdiff_eq.1]; exact hfin
    by_cases hz : (F64.sub x r).isZero = true
    · have hz' : (F64.sub x.neg r.neg).isZero = true :=
        (isZero_iff_toRat hfin').2 (by rw [hdiff_eq.2, toRat_of_isZero hz]; rfl)
      have ha1 : (F64.sub x r).abs = zero false := by
        unfold F64.abs; rw [eq_zero_of_isZero hz]; cases (F64.sub x r).sign <;> decide +kernel
      have ha2 : (F64.sub x.neg r.neg).abs = zero false := by
        unfold F64.abs; rw [eq_zero_of_isZero hz']; cases (F64.sub x.neg r.neg).sign <;> decide +kernel
      rw [ha1, ha2]
    · have hz' : (F64.sub x.neg r.neg).isZero = false := by
        cases hc : (F64.sub x.neg r.neg).isZero
        · rfl
        · have : (F64.sub x r).toRat = 0 := by have := toRat_of_isZero hc; rw [hdiff_eq.2] at this; grind
          rw [(isZero_iff_toRat hfin).2 this] at hz; simp at hz
      have hne_val : (F64.sub x.neg r.neg).abs.toRat = (F64.sub x r).abs.toRat := by
        have habs_val : ∀ y : F64, y.isFinite = true → y.abs.toRat = Rat.abs y.toRat := by
          intro y hy; unfold F64.abs
          cases hsn : y.sign
          · simp only [Bool.false_eq_true, ↓reduceIte]
            rw [toRat_of_finite hy, hsn]; simp only [Bool.false_eq_true, ↓reduceIte]
            rw [abs_of_nonneg (mantVal_nonneg y)]
          · simp only [↓reduceIte]
            rw [toRat_neg, toRat_of_finite hy, hsn]; simp only [↓reduceIte, Rat.neg_neg]
            rw [abs_neg, abs_of_nonneg (mantVal_nonneg y)]
        rw [habs_val _ hfin', habs_val _ hfin, hdiff_eq.2, abs_neg]
      have haf1 : (F64.sub x.neg r.neg).abs.isFinite = true := by
        unfold F64.abs; split
        · rw [neg_isFinite]; exact hfin'
        · exact hfin'
      have haf2 : (F64.sub x r).abs.isFinite = true := by
        unfold F64.abs; split
        · rw [neg_isFinite]; exact hfin
        · exact hfin
      have haz1 : (F64.sub x.neg r.neg).abs.isZero = false := by
        unfold F64.abs; split
        · rw [neg_isZero]; exact hz'
        · exact hz'
      exact toRat_inj haf1 haf2 haz1 hne_val
  · unfold F64.sub
    rw [neg_neg, add_of_finite hxnf hr, add_of_finite hx hrnf, toRat_neg, toRat_neg]
    have hne : x.toRat + -r.toRat ≠ 0 := by
      intro hc; apply hfin; unfold F64.sub; rw [add_of_finite hx hrnf, toRat_neg, hc]; exact zero_isFinite _
    have hne' : -x.toRat + r.toRat ≠ 0 := by grind
    rw [ite_eq_right hne', ite_eq_right hne, show -x.toRat + r.toRat = -(x.toRat + -r.toRat) by grind,
      ofRat_neg_eq _ hne]
    unfold F64.abs; rw [(neg_fields _).1, neg_neg]
    cases (ofRat (x.toRat + -r.toRat)).sign <;> simp

private theorem float_round_int_neg_fin {x : F64} (hx : x.isFinite = true) (hz : x.isZero = false)
    (hs : x.sign = false) :
    float_round_int x.neg = (float_round_int x).map Neg.neg := by
  have hxnf : x.neg.isFinite = true := by rw [neg_isFinite]; exact hx
  have hxnz : x.neg.isZero = false := by rw [neg_isZero]; exact hz
  have hxns : x.neg.sign = true := by rw [(neg_fields x).1, hs]; rfl
  have hrf : (F64.roundAway x).isFinite = true := by
    unfold F64.roundAway
    simp only [isNaN_false_of_finite hx, hx, hz, hs, Bool.not_true, Bool.false_eq_true,
      Bool.or_self, ↓reduceIte]
    by_cases hbig : ((2 ^ 52 : Nat) : Rat) ≤ x.toRat
    · have h0 : 0 ≤ x.toRat := by rw [toRat_of_finite hx, hs]; simpa using mantVal_nonneg x
      obtain ⟨t, ht⟩ : ∃ t : Int, x.toRat = t := by
        rcases int_or_small hx with h | h; exact h; rw [abs_of_nonneg h0] at h; grind
      have hfl : (x.toRat + mkRat 1 2).floor = t := by
        rw [ht, rat_half_eq]; exact rat_floor_eq_of_bounds (by grind) (by push_cast; grind)
      rw [hfl]; unfold ofIntS
      split
      · exact zero_isFinite _
      · show (ofRat (t : Rat)).isFinite = true; rw [← ht, ofRat_toRat hx hz]; exact hx
    · have hlt : x.toRat < ((2 ^ 52 : Nat) : Rat) := by grind
      have h0 : 0 ≤ x.toRat := by rw [toRat_of_finite hx, hs]; simpa using mantVal_nonneg x
      have h1 : (((x.toRat + mkRat 1 2).floor : Int) : Rat) ≤ x.toRat + mkRat 1 2 := Rat.floor_le _
      have h2 : x.toRat + mkRat 1 2 < (((x.toRat + mkRat 1 2).floor + 1 : Int) : Rat) := Rat.lt_floor_add_one _
      have hhalf : mkRat 1 2 = 1 / 2 := rat_half_eq
      rw [hhalf] at h1 h2
      have c1 : (0 : Int) < (x.toRat + mkRat 1 2).floor + 1 :=
        Rat.intCast_lt_intCast.1 (show ((0 : Int) : Rat) < _ by change (0 : Rat) < _; grind)
      have c2 : (x.toRat + mkRat 1 2).floor < ((2 ^ 52 + 1 : Nat) : Int) :=
        Rat.intCast_lt_intCast.1 (by
          show _ < ((2 ^ 52 + 1 : Nat) : Rat); rw [Rat.natCast_add]; change _ < ((2 ^ 52 : Nat) : Rat) + 1; grind)
      exact (ofIntS_exact false (by omega)).1
  have hro_neg := roundAway_neg_fin hx hz hs
  have hsub_eq := sub_abs_neg_eq hx hrf
  have hdiv_neg : F64.div x.neg d2 = (F64.div x d2).neg := by
    rw [div_of_finite hxnf d2_facts.1 d2_facts.2.1, div_of_finite hx d2_facts.1 d2_facts.2.1, toRat_neg]
    have he : -x.toRat / d2.toRat = -(x.toRat / d2.toRat) := neg_div' _ _
    rw [he]
    split
    · rename_i h0
      have : x.toRat / d2.toRat = 0 := by grind
      rw [ite_eq_left this, hxns, hs, d2_facts.2.2.1]; decide +kernel
    · rename_i hne
      have : x.toRat / d2.toRat ≠ 0 := by grind
      rw [ite_eq_right this]; exact ofRat_neg_eq _ this
  have htrunc_neg : ∀ y : F64, y.isFinite = true → y.neg.truncInt = -y.truncInt := by
    intro y hy
    by_cases hyz : y.isZero = true
    · have hyz' : y.neg.isZero = true := by rw [neg_isZero]; exact hyz
      unfold F64.truncInt F64.floorInt F64.ceilInt
      rw [toRat_of_isZero hyz, toRat_of_isZero hyz']
      have hf0' : Rat.floor (0 : Rat) = 0 := Rat.floor_intCast 0
      have hc0' : Rat.ceil (0 : Rat) = 0 := Rat.ceil_intCast 0
      rw [hf0', hc0']; cases y.sign <;> cases y.neg.sign <;> rfl
    · unfold F64.truncInt F64.floorInt F64.ceilInt
      rw [(neg_fields y).1, toRat_neg]
      cases y.sign
      · simp only [Bool.not_false, Bool.false_eq_true, ↓reduceIte]
        rw [Rat.ceil_eq_neg_floor_neg, Rat.neg_neg]
      · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
        rw [Rat.ceil_eq_neg_floor_neg, Int.neg_neg]
  have hPy_neg : ∀ y : F64, y.isFinite = true →
      PyLong_FromDouble y.neg = (PyLong_FromDouble y).map Neg.neg := by
    intro y hy
    have hynf : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
    simp [PyLong_FromDouble, isInf_false_of_finite hy, isNaN_false_of_finite hy,
      isInf_false_of_finite hynf, isNaN_false_of_finite hynf, htrunc_neg y hy, Except.map]
  unfold float_round_int
  simp only [hro_neg, hsub_eq, hdiv_neg]
  split
  · rename_i htie
    have hdf : (F64.div x d2).isFinite = true ∧ (F64.div x d2).isZero = false ∧
        (F64.div x d2).sign = false := by
      have h0 : 0 < x.toRat := by
        rw [toRat_of_finite hx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
        exact Rat.mul_pos (natCast_pos' (mant_pos_of_not_zero hz)) (pw_pos _)
      have hge_half : (1 / 2 : Rat) ≤ x.toRat := by
        apply Classical.byContradiction; intro hc
        have hlt : x.toRat < 1 / 2 := by grind
        have hfl0 : (x.toRat + mkRat 1 2).floor = 0 := by
          rw [rat_half_eq]; exact rat_floor_eq_of_bounds (by grind) (by push_cast; grind)
        have hro0 : F64.roundAway x = zero false := by
          unfold F64.roundAway; simp [isNaN_false_of_finite hx, hx, hz, hs, hfl0, ofIntS]
        have hs0 : (F64.sub x (zero false)).abs = x := by
          unfold F64.sub; rw [add_of_finite hx (by decide +kernel), toRat_neg, zero_toRat]
          simp only [Rat.neg_zero, Rat.add_zero]
          have : x.toRat ≠ 0 := by grind
          rw [ite_eq_right this, ofRat_toRat hx hz]; unfold F64.abs; simp [hs]
        rw [hro0, hs0, eq_of_finite hx dHalf_facts.1, dHalf_facts.2, rat_half_eq] at htie
        simp at htie; grind
      have hlsb_ge : -53 ≤ x.lsbExp := by
        apply Classical.byContradiction; intro hc
        have h1 : (x.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (mant_lt x)
        have h2 : pw x.lsbExp ≤ pw (-54) := pw_le (by omega)
        rw [toRat_of_finite hx, hs] at hge_half
        simp only [Bool.false_eq_true, ↓reduceIte] at hge_half
        have h3a : (x.mant : Rat) * pw x.lsbExp < ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp :=
          (Rat.mul_lt_mul_right (pw_pos _)).2 h1
        have h3b : ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp ≤ ((2 ^ 53 : Nat) : Rat) * pw (-54) :=
          Rat.mul_le_mul_of_nonneg_left h2 (by decide)
        have h4 : ((2 ^ 53 : Nat) : Rat) * pw (-54) = 1 / 2 := by
          rw [← pw_natCast, ← pw_add, show ((53 : Nat) : Int) + -54 = -1 by omega, rat_pw_neg_one]; grind
        grind
      rw [div_of_finite hx d2_facts.1 d2_facts.2.1, d2_facts.2.2.2]
      have hq : x.toRat / 2 = (x.mant : Rat) * pw (x.lsbExp - 1) := by
        rw [toRat_of_finite hx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
        have : pw (x.lsbExp - 1) = pw x.lsbExp * pw (-1) := by rw [← pw_add]; congr 1
        rw [Rat.div_def, ← rat_pw_neg_one]; grind
      have hne : x.toRat / 2 ≠ 0 := by
        rw [hq]; have := Rat.mul_pos (natCast_pos' (mant_pos_of_not_zero hz)) (pw_pos (x.lsbExp - 1)); grind
      rw [ite_eq_right hne, hq]
      obtain ⟨a, b, c, _⟩ := ofRat_dyadic_exact_pos (m := x.mant) (e := x.lsbExp - 1)
        (mant_pos_of_not_zero hz) (mant_lt x) (by omega) (by have := lsbExp_le x hx; omega)
      exact ⟨a, b, c⟩
    rw [roundAway_neg_fin hdf.1 hdf.2.1 hdf.2.2]
    have hmul_neg : ∀ y : F64, y.isFinite = true →
        F64.mul d2 y.neg = (F64.mul d2 y).neg := by
      intro y hy
      rw [mul_of_finite d2_facts.1 (by rw [neg_isFinite]; exact hy), mul_of_finite d2_facts.1 hy,
        toRat_neg]
      have he : d2.toRat * -y.toRat = -(d2.toRat * y.toRat) := by grind
      rw [he]
      split
      · rename_i h0
        have : d2.toRat * y.toRat = 0 := by grind
        rw [ite_eq_left this, (neg_fields y).1, d2_facts.2.2.1]
        cases y.sign <;> decide +kernel
      · rename_i hne
        have : d2.toRat * y.toRat ≠ 0 := by grind
        rw [ite_eq_right this]; exact ofRat_neg_eq _ this
    have hrf2 : (F64.roundAway (F64.div x d2)).isFinite = true := by
      unfold F64.roundAway
      simp only [isNaN_false_of_finite hdf.1, hdf.1, hdf.2.1, hdf.2.2, Bool.not_true,
        Bool.false_eq_true, Bool.or_self, ↓reduceIte]
      have h0 : 0 ≤ (F64.div x d2).toRat := by
        rw [toRat_of_finite hdf.1, hdf.2.2]; simpa using mantVal_nonneg _
      by_cases hbig : ((2 ^ 52 : Nat) : Rat) ≤ (F64.div x d2).toRat
      · obtain ⟨t, ht⟩ : ∃ t : Int, (F64.div x d2).toRat = t := by
          rcases int_or_small hdf.1 with h | h; exact h; rw [abs_of_nonneg h0] at h; grind
        have hfl : ((F64.div x d2).toRat + mkRat 1 2).floor = t := by
          rw [ht, rat_half_eq]; exact rat_floor_eq_of_bounds (by grind) (by push_cast; grind)
        rw [hfl]; unfold ofIntS; split
        · exact zero_isFinite _
        · show (ofRat (t : Rat)).isFinite = true; rw [← ht, ofRat_toRat hdf.1 hdf.2.1]; exact hdf.1
      · have hlt : (F64.div x d2).toRat < ((2 ^ 52 : Nat) : Rat) := by grind
        have h1 := Rat.floor_le ((F64.div x d2).toRat + mkRat 1 2)
        have h2 := Rat.lt_floor_add_one ((F64.div x d2).toRat + mkRat 1 2)
        have : ((F64.div x d2).toRat + mkRat 1 2).floor.natAbs < 2 ^ 53 := by
          rw [rat_half_eq] at h1 h2
          have c1 : (0 : Int) < ((F64.div x d2).toRat + mkRat 1 2).floor + 1 :=
            Rat.intCast_lt_intCast.1 (by
              rw [rat_half_eq]
              have hpos0 : (0 : Rat) ≤ (F64.div x d2).toRat + 1 / 2 :=
                Rat.add_nonneg h0 (by decide +kernel)
              exact Rat.not_le.1 (fun hc => Rat.not_lt.2 (Rat.le_trans hc hpos0) h2))
          have c2 : ((F64.div x d2).toRat + mkRat 1 2).floor < ((2 ^ 52 + 1 : Nat) : Int) :=
            Rat.intCast_lt_intCast.1 (by
              rw [rat_half_eq, Rat.intCast_natCast, Rat.natCast_add]
              change _ < ((2 ^ 52 : Nat) : Rat) + 1
              have ha : (((F64.div x d2).toRat + 1 / 2).floor : Rat) ≤
                  ((2 ^ 52 : Nat) : Rat) + 1 / 2 :=
                Rat.le_trans h1 (Rat.add_le_add_right.2 (Rat.le_of_lt hlt))
              have hb : ((2 ^ 52 : Nat) : Rat) + 1 / 2 < ((2 ^ 52 : Nat) : Rat) + 1 :=
                Rat.add_lt_add_left.2 (by decide +kernel)
              exact Rat.not_le.1 (fun hc => Rat.not_lt.2 (Rat.le_trans hc ha) hb))
          omega
        exact (ofIntS_exact false this).1
    rw [hmul_neg _ hrf2]
    have hmf : (F64.mul d2 (F64.roundAway (F64.div x d2))).isFinite = true := by
      have hdv_nn : 0 ≤ (F64.div x d2).toRat := by
        rw [toRat_of_finite hdf.1, hdf.2.2]; simpa using mantVal_nonneg _
      have hdv_lt : (F64.div x d2).toRat < overflowLimit / 2 := by
        have h1 := abs_toRat_lt hx
        have hx0 : 0 ≤ x.toRat := by rw [toRat_of_finite hx, hs]; simpa using mantVal_nonneg _
        rw [abs_of_nonneg hx0] at h1
        have hdiv : (F64.div x d2).toRat ≤ x.toRat / 2 := by
          rw [div_of_finite hx d2_facts.1 d2_facts.2.1, d2_facts.2.2.2]
          have hne : x.toRat / 2 ≠ 0 := by
            have : 0 < x.toRat := by
              rw [toRat_of_finite hx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
              exact Rat.mul_pos (natCast_pos' (mant_pos_of_not_zero hz)) (pw_pos _)
            grind
          rw [ite_eq_right hne]
          have hlo_half : (1 / 2 : Rat) ≤ x.toRat := by
            apply Classical.byContradiction; intro hc
            have hfl0 : (x.toRat + mkRat 1 2).floor = 0 := by
              rw [rat_half_eq]; exact rat_floor_eq_of_bounds (by grind) (by push_cast; grind)
            have hro0 : F64.roundAway x = zero false := by
              unfold F64.roundAway; simp [isNaN_false_of_finite hx, hx, hz, hs, hfl0, ofIntS]
            have hs0 : (F64.sub x (zero false)).abs = x := by
              unfold F64.sub; rw [add_of_finite hx (by decide +kernel), toRat_neg, zero_toRat]
              simp only [Rat.neg_zero, Rat.add_zero]
              rw [ite_eq_right (by grind : x.toRat ≠ 0), ofRat_toRat hx hz]; unfold F64.abs; simp [hs]
            rw [hro0, hs0, eq_of_finite hx dHalf_facts.1, dHalf_facts.2, rat_half_eq] at htie
            simp at htie; grind
          have hlsb_ge : -53 ≤ x.lsbExp := by
            apply Classical.byContradiction; intro hc
            have ha : (x.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (mant_lt x)
            have hb : pw x.lsbExp ≤ pw (-54) := pw_le (by omega)
            rw [toRat_of_finite hx, hs] at hlo_half
            simp only [Bool.false_eq_true, ↓reduceIte] at hlo_half
            have h3a : (x.mant : Rat) * pw x.lsbExp < ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp :=
              (Rat.mul_lt_mul_right (pw_pos _)).2 ha
            have h3b : ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp ≤ ((2 ^ 53 : Nat) : Rat) * pw (-54) :=
              Rat.mul_le_mul_of_nonneg_left hb (by decide)
            have h4 : ((2 ^ 53 : Nat) : Rat) * pw (-54) = 1 / 2 := by
              rw [← pw_natCast, ← pw_add, show ((53 : Nat) : Int) + -54 = -1 by omega, rat_pw_neg_one]; grind
            grind
          have hq : x.toRat / 2 = (x.mant : Rat) * pw (x.lsbExp - 1) := by
            rw [toRat_of_finite hx, hs]; simp only [Bool.false_eq_true, ↓reduceIte]
            have : pw (x.lsbExp - 1) = pw x.lsbExp * pw (-1) := by rw [← pw_add]; congr 1
            rw [Rat.div_def, ← rat_pw_neg_one]; grind
          rw [hq, (ofRat_dyadic_exact (m := x.mant) (e := x.lsbExp - 1) (mant_lt x) (by omega) (by have := lsbExp_le x hx; omega)).2]
          exact Rat.le_refl
        grind
      have hr2_bounds : 0 ≤ (F64.roundAway (F64.div x d2)).toRat ∧
          (F64.roundAway (F64.div x d2)).toRat < overflowLimit / 2 := by
        unfold F64.roundAway
        simp only [isNaN_false_of_finite hdf.1, hdf.1, hdf.2.1, hdf.2.2, Bool.not_true,
          Bool.false_eq_true, Bool.or_self, ↓reduceIte]
        have hfl_le := Rat.floor_le ((F64.div x d2).toRat + mkRat 1 2)
        have hfl_lt := Rat.lt_floor_add_one ((F64.div x d2).toRat + mkRat 1 2)
        rw [rat_half_eq] at hfl_le hfl_lt
        have hnn : 0 ≤ ((F64.div x d2).toRat + mkRat 1 2).floor := by
          have c1 : (0 : Int) < ((F64.div x d2).toRat + mkRat 1 2).floor + 1 :=
            Rat.intCast_lt_intCast.1 (by
              rw [rat_half_eq]
              have hpos0 : (0 : Rat) ≤ (F64.div x d2).toRat + 1 / 2 :=
                Rat.add_nonneg hdv_nn (by decide +kernel)
              exact Rat.not_le.1 (fun hc => Rat.not_lt.2 (Rat.le_trans hc hpos0) hfl_lt))
          omega
        by_cases hbig : ((2 ^ 52 : Nat) : Rat) ≤ (F64.div x d2).toRat
        · obtain ⟨t, ht⟩ : ∃ t : Int, (F64.div x d2).toRat = t := by
            rcases int_or_small hdf.1 with h | h; exact h; rw [abs_of_nonneg hdv_nn] at h; grind
          have hfl : ((F64.div x d2).toRat + mkRat 1 2).floor = t := by
            rw [ht, rat_half_eq]; exact rat_floor_eq_of_bounds (by grind) (by push_cast; grind)
          rw [hfl]; unfold ofIntS
          split
          · rename_i h0; rw [zero_toRat]; constructor
            · exact Rat.le_refl
            · grind
          · show 0 ≤ (ofRat (t : Rat)).toRat ∧ (ofRat (t : Rat)).toRat < overflowLimit / 2
            rw [← ht, ofRat_toRat hdf.1 hdf.2.1]; exact ⟨hdv_nn, hdv_lt⟩
        · have hnat : ((F64.div x d2).toRat + mkRat 1 2).floor.natAbs < 2 ^ 53 := by
            have hlt : (F64.div x d2).toRat < ((2 ^ 52 : Nat) : Rat) :=
              Classical.byContradiction (fun hc => hbig (Rat.not_lt.1 hc))
            have c2 : ((F64.div x d2).toRat + mkRat 1 2).floor < ((2 ^ 52 + 1 : Nat) : Int) :=
              Rat.intCast_lt_intCast.1 (by
                show _ < ((2 ^ 52 + 1 : Nat) : Rat); rw [Rat.natCast_add]
                change _ < ((2 ^ 52 : Nat) : Rat) + 1
                have h1 : (((F64.div x d2).toRat + 1 / 2).floor : Rat) ≤
                    ((2 ^ 52 : Nat) : Rat) + 1 / 2 :=
                  Rat.le_trans hfl_le (Rat.add_le_add_right.2 (Rat.le_of_lt hlt))
                have h2 : ((2 ^ 52 : Nat) : Rat) + 1 / 2 < ((2 ^ 52 : Nat) : Rat) + 1 :=
                  Rat.add_lt_add_left.2 (by decide +kernel)
                rw [rat_half_eq]
                exact Rat.not_le.1 (fun hc => by
                  have h3 := Rat.le_trans hc h1
                  exact Rat.not_lt.2 h3 h2))
            omega
          rw [(ofIntS_exact false hnat).2]
          constructor
          · exact Rat.intCast_le_intCast.2 hnn
          · have h1 : ((2 ^ 52 + 1 : Nat) : Rat) < overflowLimit / 2 := by
              unfold overflowLimit; have := pw_le (show (0 : Int) ≤ 970 by omega); grind
            have hlt : (F64.div x d2).toRat < ((2 ^ 52 : Nat) : Rat) :=
              Classical.byContradiction (fun hc => hbig (Rat.not_lt.1 hc))
            have c2r : (((F64.div x d2).toRat + mkRat 1 2).floor : Rat) < ((2 ^ 52 + 1 : Nat) : Rat) := by
              rw [Rat.natCast_add, rat_half_eq]
              change _ < ((2 ^ 52 : Nat) : Rat) + 1
              have ha : (((F64.div x d2).toRat + 1 / 2).floor : Rat) ≤
                  ((2 ^ 52 : Nat) : Rat) + 1 / 2 :=
                Rat.le_trans hfl_le (Rat.add_le_add_right.2 (Rat.le_of_lt hlt))
              have hb : ((2 ^ 52 : Nat) : Rat) + 1 / 2 < ((2 ^ 52 : Nat) : Rat) + 1 :=
                Rat.add_lt_add_left.2 (by decide +kernel)
              exact Rat.not_le.1 (fun hc => Rat.not_lt.2 (Rat.le_trans hc ha) hb)
            exact Rat.not_le.1 (fun hc => Rat.not_lt.2 (Rat.le_trans hc (Rat.le_of_lt c2r)) h1)
      rw [mul_of_finite d2_facts.1 hrf2, d2_facts.2.2.2]
      split
      · exact zero_isFinite _
      · apply (ofRat_isFinite _).2
        rw [abs_of_nonneg (by grind)]; grind
    exact hPy_neg _ hmf
  · exact hPy_neg _ hrf

theorem floatRoundHalfEven_proven : FloatRoundHalfEven := by
  intro x hx
  by_cases hz : x.isZero = true
  · have hro : F64.roundAway x = x := by unfold F64.roundAway; simp [isNaN_false_of_finite hx, hz]
    obtain ⟨hd_fin, hd_v⟩ := sub_self_eq_zero hx hx rfl
    have habs_fin : (F64.sub x x).abs.isFinite = true := by
      unfold F64.abs
      split
      · rw [neg_isFinite]; exact hd_fin
      · exact hd_fin
    have habs_v : (F64.sub x x).abs.toRat = 0 := by
      unfold F64.abs
      split
      · rw [toRat_neg, hd_v]; rfl
      · exact hd_v
    have heq : F64.eq (F64.sub x x).abs dHalf = false := by
      rw [eq_of_finite habs_fin dHalf_facts.1, dHalf_facts.2, habs_v, rat_half_eq]; simp; grind
    have htr : x.truncInt = 0 := by
      unfold F64.truncInt F64.floorInt F64.ceilInt
      rw [toRat_of_isZero hz]
      have hf0' : Rat.floor (0 : Rat) = 0 := Rat.floor_intCast 0
      have hc0' : Rat.ceil (0 : Rat) = 0 := Rat.ceil_intCast 0
      rw [hf0', hc0']; split <;> rfl
    refine ⟨0, ?_, ?_, ?_⟩
    · simp [float_round_int, hro, heq, PyLong_FromDouble, isInf_false_of_finite hx,
        isNaN_false_of_finite hx, htr]
    · rw [toRat_of_isZero hz]; simp; rw [show (0 - 0 : Rat) = 0 by grind, abs_of_nonneg (a := 0) (by decide)]; grind
    · rw [toRat_of_isZero hz]; simp
  · have hz' : x.isZero = false := by cases hc : x.isZero <;> simp_all
    cases hs : x.sign
    · exact round_half_even_aux_pos hx hz' hs
    · have hxnf : x.neg.isFinite = true := by rw [neg_isFinite]; exact hx
      have hxnz : x.neg.isZero = false := by rw [neg_isZero]; exact hz'
      have hxns : x.neg.sign = false := by rw [(neg_fields x).1, hs]; rfl
      obtain ⟨n, h1, h2, h3⟩ := round_half_even_aux_pos hxnf hxnz hxns
      refine ⟨-n, ?_, ?_, ?_⟩
      · have hsym := float_round_int_neg_fin hxnf hxnz hxns
        rw [neg_neg, h1] at hsym
        exact hsym
      · rw [toRat_neg] at h2
        have : -x.toRat - (n : Rat) = -(x.toRat - ((-n : Int) : Rat)) := by push_cast; grind
        rw [this, abs_neg] at h2; exact h2
      · intro heq
        rw [toRat_neg] at h3
        have : -x.toRat - (n : Rat) = -(x.toRat - ((-n : Int) : Rat)) := by push_cast; grind
        have := h3 (by rw [this, abs_neg]; exact heq)
        omega

/-! ## 3. `float-hash-numeric-tower` -/

private theorem d2_28_facts :
    (F64.ofBits 0x41b0000000000000).isFinite = true ∧
    (F64.ofBits 0x41b0000000000000).toRat = ((2 ^ 28 : Nat) : Rat) := by
  exact ⟨by decide +kernel, by decide +kernel⟩

private theorem hashModulus_val : hashModulus = 2 ^ 61 - 1 := rfl
private theorem hashBits_val : hashBits = 61 := rfl

private theorem hashModulus_pos : 0 < hashModulus := by decide +kernel

private theorem pow2_61_mod : 2 ^ 61 % hashModulus = 1 := by decide +kernel

private theorem pow2_61_pow_mul_mod (a k : Nat) :
    (a * (2 ^ 61) ^ k) % hashModulus = a % hashModulus := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_mod, pow2_61_mod, Nat.mul_one, Nat.mod_mod, ih]

private theorem add_eq_or_of_and_zero : ∀ a b : Nat, a &&& b = 0 → a ||| b = a + b := by
  intro a b h
  induction hsum : a + b using Nat.strongRecOn generalizing a b with
  | ind s ih =>
    by_cases ha : a = 0
    · subst ha; simpa using hsum
    · by_cases hb : b = 0
      · subst hb; simpa using hsum
      · have hmod : ¬ (a % 2 = 1 ∧ b % 2 = 1) := by
          intro ⟨h1, h2⟩
          have := congrArg (·.testBit 0) h
          rw [Nat.testBit_and, Nat.zero_testBit, Nat.testBit_zero, Nat.testBit_zero, h1, h2] at this
          cases this
        have hdiv : (a / 2) &&& (b / 2) = 0 := by
          apply Nat.eq_of_testBit_eq; intro i
          have := congrArg (·.testBit (i + 1)) h
          rw [Nat.testBit_and, Nat.zero_testBit, Nat.testBit_succ, Nat.testBit_succ] at this
          rw [Nat.testBit_and, Nat.zero_testBit]
          exact this
        have hlt_s : a / 2 + b / 2 < s := by
          have := Nat.div_add_mod a 2; have := Nat.div_add_mod b 2; omega
        have hstep := ih (a / 2 + b / 2) hlt_s (a / 2) (b / 2) hdiv rfl
        have hadd : s / 2 = a / 2 + b / 2 := by
          have := Nat.div_add_mod a 2; have := Nat.div_add_mod b 2
          have := Nat.mod_lt a (by omega : 0 < 2)
          have := Nat.mod_lt b (by omega : 0 < 2)
          omega
        apply Nat.eq_of_testBit_eq; intro i
        cases i with
        | zero =>
          rw [Nat.testBit_or, Nat.testBit_zero, Nat.testBit_zero, Nat.testBit_zero]
          have : a % 2 < 2 := Nat.mod_lt a (by omega)
          have : b % 2 < 2 := Nat.mod_lt b (by omega)
          have : s % 2 = a % 2 + b % 2 := by omega
          rw [this]
          match ha2 : a % 2, hb2 : b % 2 with
          | 0, 0 => rfl
          | 0, 1 => rfl
          | 1, 0 => rfl
          | 1, 1 => exact (hmod ⟨ha2, hb2⟩).elim
          | _ + 2, _ => omega
          | _, _ + 2 => omega
        | succ i =>
          rw [Nat.testBit_or, Nat.testBit_succ, Nat.testBit_succ, Nat.testBit_succ, hadd, ← hstep,
            Nat.testBit_or]

private theorem add_or_of_lt {r q n : Nat} (hq : q < 2 ^ n) :
    (r * 2 ^ n) ||| q = r * 2 ^ n + q := by
  apply add_eq_or_of_and_zero
  apply Nat.eq_of_testBit_eq; intro j
  rw [Nat.testBit_and, Nat.testBit_mul_two_pow, Nat.zero_testBit]
  by_cases hj : n ≤ j
  · have hq0 : q.testBit j = false := Nat.testBit_lt_two_pow (by
      calc q < 2 ^ n := hq
        _ ≤ 2 ^ j := Nat.pow_le_pow_right (by omega) hj)
    simp [hq0]
  · simp [hj]

private theorem hashRotate_spec {x n : Nat} (hx : x < hashModulus) (hn : n < 61) :
    hashRotate x n < hashModulus ∧ hashRotate x n = (x * 2 ^ n) % hashModulus := by
  unfold hashRotate
  rw [hashBits_val]
  have hmod64 : ((x * 2 ^ n) % 2 ^ 64) &&& hashModulus = (x * 2 ^ n) % 2 ^ 61 := by
    rw [hashModulus_val, Nat.and_two_pow_sub_one_eq_mod]
    have hdvd : 2 ^ 61 ∣ 2 ^ 64 := ⟨2 ^ 3, by decide⟩
    exact Nat.mod_mod_of_dvd _ hdvd
  rw [hmod64]
  let q := x / 2 ^ (61 - n)
  let r := x % 2 ^ (61 - n)
  have hx_eq : x = q * 2 ^ (61 - n) + r := by
    have := Nat.div_add_mod x (2 ^ (61 - n))
    rw [Nat.mul_comm] at this
    exact this.symm
  have hr_lt : r < 2 ^ (61 - n) := Nat.mod_lt x (Nat.two_pow_pos _)
  have hpow : 2 ^ (61 - n) * 2 ^ n = 2 ^ 61 := by
    rw [← Nat.pow_add, Nat.sub_add_cancel (by omega)]
  have hmul : x * 2 ^ n = q * 2 ^ 61 + r * 2 ^ n := by
    calc x * 2 ^ n = (q * 2 ^ (61 - n) + r) * 2 ^ n := by rw [hx_eq]
      _ = q * (2 ^ (61 - n) * 2 ^ n) + r * 2 ^ n := by rw [Nat.add_mul, Nat.mul_assoc]
      _ = q * 2 ^ 61 + r * 2 ^ n := by rw [hpow]
  have hr_mul_lt : r * 2 ^ n < 2 ^ 61 := by
    calc r * 2 ^ n < 2 ^ (61 - n) * 2 ^ n := Nat.mul_lt_mul_of_pos_right hr_lt (Nat.two_pow_pos _)
      _ = 2 ^ 61 := hpow
  have hmod61 : (x * 2 ^ n) % 2 ^ 61 = r * 2 ^ n := by
    rw [hmul, Nat.mul_comm q (2 ^ 61), Nat.mul_add_mod, Nat.mod_eq_of_lt hr_mul_lt]
  have hq_lt : q < 2 ^ n := by
    apply Nat.div_lt_of_lt_mul
    calc x < hashModulus := hx
      _ < 2 ^ 61 := by decide +kernel
      _ = 2 ^ (61 - n) * 2 ^ n := hpow.symm
  rw [hmod61, show x / 2 ^ (61 - n) = q from rfl, add_or_of_lt hq_lt]
  have hy_lt : r * 2 ^ n + q < hashModulus := by
    have hle1 : r ≤ 2 ^ (61 - n) - 1 := by omega
    have hle2 : q ≤ 2 ^ n - 1 := by omega
    have hpos : 0 < 2 ^ n := Nat.two_pow_pos n
    have hsub : (2 ^ (61 - n) - 1) * 2 ^ n = 2 ^ 61 - 2 ^ n := by
      rw [Nat.sub_mul, Nat.one_mul, hpow]
    have hm1 : r * 2 ^ n ≤ 2 ^ 61 - 2 ^ n := by
      rw [← hsub]; exact Nat.mul_le_mul_right _ hle1
    have h2n_le : 2 ^ n ≤ 2 ^ 61 := by
      calc 2 ^ n ≤ 2 ^ (61 - n) * 2 ^ n := Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)
        _ = 2 ^ 61 := hpow
    have hbound : r * 2 ^ n + q ≤ 2 ^ 61 - 1 := by omega
    have hne : r * 2 ^ n + q ≠ 2 ^ 61 - 1 := by
      intro heq
      have hq_eq : q = 2 ^ n - 1 := by omega
      have hr_eq : r = 2 ^ (61 - n) - 1 := by
        have : r * 2 ^ n = (2 ^ (61 - n) - 1) * 2 ^ n := by omega
        exact Nat.eq_of_mul_eq_mul_right hpos this
      have hx_max : x = 2 ^ 61 - 1 := by
        rw [hx_eq, hq_eq, hr_eq]
        have hsub' : (2 ^ n - 1) * 2 ^ (61 - n) = 2 ^ 61 - 2 ^ (61 - n) := by
          rw [Nat.sub_mul, Nat.one_mul, Nat.mul_comm, hpow]
        have h2k_pos := Nat.two_pow_pos (61 - n)
        have h2k_le : 2 ^ (61 - n) ≤ 2 ^ 61 := by
          calc 2 ^ (61 - n) ≤ 2 ^ (61 - n) * 2 ^ n := Nat.le_mul_of_pos_right _ hpos
            _ = 2 ^ 61 := hpow
        omega
      rw [hashModulus_val] at hx
      omega
    rw [hashModulus_val]; omega
  refine ⟨hy_lt, ?_⟩
  have ha_eq : x * 2 ^ n = q * hashModulus + (r * 2 ^ n + q) := by
    rw [hmul, hashModulus_val]
    have : 1 ≤ 2 ^ 61 := Nat.two_pow_pos 61
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    have hq_le : q ≤ q * 2 ^ 61 := Nat.le_mul_of_pos_right q this
    omega
  rw [ha_eq, Nat.mul_comm q hashModulus, Nat.mul_add_mod, Nat.mod_eq_of_lt hy_lt]

private theorem hashRotate_zero_lt (n : Nat) : hashRotate 0 n = 0 := by
  unfold hashRotate; simp

private theorem hash_congr_of_dyadic {x_loop : Nat} {e_loop : Int} {q : Rat}
    (hx_lt : x_loop < hashModulus)
    (hval : (x_loop : Rat) * pw e_loop = Rat.abs q) :
    let e' : Nat := if 0 ≤ e_loop then (e_loop % hashBits).toNat
      else (hashBits : Int).toNat - 1 - ((-1 - e_loop) % hashBits).toNat
    let x1 := hashRotate x_loop e'
    x1 < hashModulus ∧
    (x1 * q.den) % hashModulus = q.num.natAbs % hashModulus ∧
    (q ≠ 0 → 0 < x1) := by
  let e' : Nat := if 0 ≤ e_loop then (e_loop % hashBits).toNat
    else (hashBits : Int).toNat - 1 - ((-1 - e_loop) % hashBits).toNat
  have he'_lt : e' < 61 := by
    simp only [e', hashBits_val]
    split <;> omega
  obtain ⟨hx1_lt, hx1_mod⟩ := hashRotate_spec hx_lt he'_lt
  have hden_pos : 0 < q.den := q.den_pos
  have habs_eq : Rat.abs q = (q.num.natAbs : Rat) / (q.den : Rat) := by
    by_cases hq0 : q = 0
    · subst hq0; decide +kernel
    · have h := (natAbs_div_den hq0).2.2
      rw [h]
      by_cases hn : q < 0
      · simp [hn, abs_of_nonpos (Rat.le_of_lt hn)]
      · simp [hn, abs_of_nonneg (Rat.not_lt.1 hn)]
  have hcong : (hashRotate x_loop e' * q.den) % hashModulus = q.num.natAbs % hashModulus := by
    rw [hx1_mod, Nat.mod_mul_mod]
    rw [habs_eq] at hval
    by_cases he : 0 ≤ e_loop
    · let k : Nat := (e_loop / 61).toNat
      have he_eq : e_loop = ((e' + 61 * k : Nat) : Int) := by
        simp only [e', hashBits_val, ite_eq_left he]; omega
      have hnat_eq : x_loop * 2 ^ (e' + 61 * k) * q.den = q.num.natAbs := by
        have hr : ((x_loop * 2 ^ (e' + 61 * k) * q.den : Nat) : Rat) = (q.num.natAbs : Rat) := by
          rw [he_eq, pw_natCast] at hval
          have hd_ne : (q.den : Rat) ≠ 0 := by have := natCast_pos' hden_pos; grind
          have := congrArg (· * (q.den : Rat)) hval
          rw [Rat.div_mul_cancel hd_ne] at this
          rw [Rat.natCast_mul, Rat.natCast_mul]
          exact this
        exact Rat.natCast_inj.1 hr
      have : (x_loop * 2 ^ e' * q.den) % hashModulus =
          (x_loop * 2 ^ e' * q.den * (2 ^ 61) ^ k) % hashModulus := (pow2_61_pow_mul_mod _ k).symm
      rw [this]
      congr 1
      calc x_loop * 2 ^ e' * q.den * (2 ^ 61) ^ k
          = x_loop * (2 ^ e' * (2 ^ 61) ^ k) * q.den := by
              rw [Nat.mul_assoc, Nat.mul_comm q.den, ← Nat.mul_assoc, ← Nat.mul_assoc]
        _ = x_loop * (2 ^ e' * 2 ^ (61 * k)) * q.den := by rw [Nat.pow_mul]
        _ = x_loop * 2 ^ (e' + 61 * k) * q.den := by rw [← Nat.pow_add]
        _ = q.num.natAbs := hnat_eq
    · let k : Nat := ((-1 - e_loop) / 61).toNat + 1
      let m : Nat := (-e_loop).toNat
      have hm_eq : m + e' = 61 * k := by
        simp only [e', m, k, hashBits_val, ite_eq_right he]; omega
      have hnat_eq : x_loop * q.den = q.num.natAbs * 2 ^ m := by
        have hr : ((x_loop * q.den : Nat) : Rat) = ((q.num.natAbs * 2 ^ m : Nat) : Rat) := by
          have hpw : pw e_loop = ((2 ^ m : Nat) : Rat)⁻¹ := by
            rw [show e_loop = -(m : Int) by omega, pw_neg, pw_natCast]
          rw [hpw] at hval
          have hd_ne : (q.den : Rat) ≠ 0 := by have := natCast_pos' hden_pos; grind
          have h2_ne : ((2 ^ m : Nat) : Rat) ≠ 0 := by have := natCast_pos' (Nat.two_pow_pos m); grind
          have h1 := congrArg (· * (q.den : Rat)) hval
          rw [Rat.div_mul_cancel hd_ne] at h1
          have h2 := congrArg (· * ((2 ^ m : Nat) : Rat)) h1
          rw [Rat.mul_assoc (x_loop : Rat), Rat.mul_comm ((2 ^ m : Nat) : Rat)⁻¹ _,
            ← Rat.mul_assoc (x_loop : Rat), Rat.mul_assoc ((x_loop : Rat) * (q.den : Rat)),
            Rat.inv_mul_cancel _ h2_ne, Rat.mul_one] at h2
          rw [Rat.natCast_mul, Rat.natCast_mul]
          exact h2
        exact Rat.natCast_inj.1 hr
      calc (x_loop * 2 ^ e' * q.den) % hashModulus
          = (x_loop * q.den * 2 ^ e') % hashModulus := by
              rw [Nat.mul_assoc, Nat.mul_comm (2 ^ e'), ← Nat.mul_assoc]
        _ = (q.num.natAbs * 2 ^ m * 2 ^ e') % hashModulus := by rw [hnat_eq]
        _ = (q.num.natAbs * (2 ^ m * 2 ^ e')) % hashModulus := by rw [Nat.mul_assoc]
        _ = (q.num.natAbs * 2 ^ (m + e')) % hashModulus := by rw [← Nat.pow_add]
        _ = (q.num.natAbs * (2 ^ 61) ^ k) % hashModulus := by rw [hm_eq, Nat.pow_mul]
        _ = q.num.natAbs % hashModulus := pow2_61_pow_mul_mod _ k
  refine ⟨hx1_lt, hcong, fun hq => ?_⟩
  apply Classical.byContradiction; intro hc
  have hx1_0 : hashRotate x_loop e' = 0 := Nat.eq_zero_of_not_pos hc
  have hx_pos : 0 < x_loop := by
    apply Classical.byContradiction; intro h0
    have : x_loop = 0 := Nat.eq_zero_of_not_pos h0
    rw [this, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul] at hval
    have habs0 : Rat.abs q = 0 := hval.symm
    exact hq (by
      by_cases hn : q < 0
      · rw [abs_of_nonpos (Rat.le_of_lt hn)] at habs0
        have := congrArg Neg.neg habs0; simpa using this
      · rw [abs_of_nonneg (Rat.not_lt.1 hn)] at habs0; exact habs0)
  have hpow_ne : ∀ k a : Nat, 0 < a → a < hashModulus → (a * 2 ^ k) % hashModulus ≠ 0 := by
    intro k
    induction k with
    | zero => intro a h1 h2; simp [Nat.mod_eq_of_lt h2]; omega
    | succ k ih =>
      intro a h1 h2 hzero
      have hmul_zero : ((a * 2 ^ k) % hashModulus * 2) % hashModulus = 0 := by
        rw [Nat.pow_succ, ← Nat.mul_assoc] at hzero
        rwa [Nat.mul_mod, show 2 % hashModulus = 2 by decide +kernel] at hzero
      let r := (a * 2 ^ k) % hashModulus
      have hr_lt : r < hashModulus := Nat.mod_lt _ hashModulus_pos
      have hr_pos : 0 < r := by
        have := ih a h1 h2; omega
      have h2r_pos : 0 < r * 2 := by omega
      have h2r_lt : r * 2 < hashModulus * 2 := Nat.mul_lt_mul_of_pos_right hr_lt (by omega)
      have : r * 2 = hashModulus := by
        obtain ⟨c, hc⟩ := Nat.dvd_of_mod_eq_zero hmul_zero
        have hc_pos : 0 < c := by
          cases c with
          | zero => simp at hc; omega
          | succ c' => omega
        have hc_lt : c < 2 := by
          rw [hc] at h2r_lt
          exact Nat.lt_of_mul_lt_mul_left h2r_lt
        have hc1 : c = 1 := by omega
        rw [hc1, Nat.mul_one] at hc; exact hc
      rw [hashModulus_val] at this
      have : 2 ^ 61 % 2 = 0 := by decide +kernel
      omega
  exact hpow_ne e' x_loop hx_pos hx_lt (by rwa [← hx1_mod])

private theorem mul_pw28_exact {x : F64} {m : Nat} {e : Int}
    (hx : x.isFinite = true) (hm0 : 0 < m) (hm : m < 2 ^ 53)
    (hv : x.toRat = (m : Rat) * pw e) (he1 : -1074 ≤ e + 28) (he2 : e + 28 ≤ 971) :
    (F64.mul x (F64.ofBits 0x41b0000000000000)).isFinite = true ∧
    (F64.mul x (F64.ofBits 0x41b0000000000000)).isZero = false ∧
    (F64.mul x (F64.ofBits 0x41b0000000000000)).sign = false ∧
    (F64.mul x (F64.ofBits 0x41b0000000000000)).toRat = (m : Rat) * pw (e + 28) := by
  rw [mul_of_finite hx d2_28_facts.1, hv, d2_28_facts.2]
  have hprod : ((m : Rat) * pw e) * ((2 ^ 28 : Nat) : Rat) = (m : Rat) * pw (e + 28) := by
    rw [show ((2 ^ 28 : Nat) : Rat) = pw 28 by
      rw [show (28 : Int) = ((28 : Nat) : Int) from rfl, pw_natCast],
      Rat.mul_assoc, ← pw_add]
  rw [hprod]
  have hpos : 0 < (m : Rat) * pw (e + 28) := Rat.mul_pos (natCast_pos' hm0) (pw_pos _)
  rw [ite_eq_right (by grind : (m : Rat) * pw (e + 28) ≠ 0)]
  exact ofRat_dyadic_exact_pos hm0 hm he1 he2

private theorem hashLoop_spec {m1 : F64} {e0 : Int} {M : Nat}
    (hm1_fin : m1.isFinite = true) (_hm1_s : m1.sign = false)
    (hM0 : 0 < M) (hM_lt : M < 2 ^ 53)
    (hm1_v : m1.toRat = (M : Rat) * pw (-53)) :
    let r := hashLoop 4 m1 e0 0
    r.2 < hashModulus ∧ (r.2 : Rat) * pw r.1 = (M : Rat) * pw (e0 - 53) := by
  have hm1_nz : m1.isZero = false := by
    cases hc : m1.isZero
    · rfl
    · rw [toRat_of_isZero hc] at hm1_v
      have := Rat.mul_pos (natCast_pos' hM0) (pw_pos (-53)); grind
  -- Step 1
  obtain ⟨ha_fin, _, ha_s, ha_v⟩ := mul_pw28_exact hm1_fin hM0 hM_lt hm1_v (by omega) (by omega)
  rw [show (-53 : Int) + 28 = -25 by omega] at ha_v
  let y1 := M / 2 ^ 25
  let r1 := M % 2 ^ 25
  have hM_eq : M = y1 * 2 ^ 25 + r1 := by
    have := Nat.div_add_mod M (2 ^ 25); rw [Nat.mul_comm] at this; exact this.symm
  have hr1_lt : r1 < 2 ^ 25 := Nat.mod_lt M (Nat.two_pow_pos 25)
  have hy1_lt : y1 < 2 ^ 28 := by omega
  have hy1_fl : ((F64.mul m1 (F64.ofBits 0x41b0000000000000)).truncInt) = (y1 : Int) := by
    unfold F64.truncInt F64.floorInt
    simp only [ha_s, Bool.false_eq_true, ↓reduceIte, ha_v]
    have hpw : pw (-25) = ((2 ^ 25 : Nat) : Rat)⁻¹ := by
      rw [show (-25 : Int) = -((25 : Nat) : Int) by omega, pw_neg, pw_natCast]
    have hlo : (y1 : Rat) ≤ (M : Rat) * pw (-25) := by
      rw [hpw]
      have hpos := natCast_pos' (Nat.two_pow_pos 25)
      have h1 : (y1 : Rat) * ((2 ^ 25 : Nat) : Rat) ≤ (M : Rat) := by
        exact_mod_cast (by
          have : y1 * 2 ^ 25 ≤ M := by rw [hM_eq]; omega
          exact this)
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (Rat.inv_pos.2 hpos))
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at h2
      exact h2
    have hhi : (M : Rat) * pw (-25) < ((y1 + 1 : Int) : Rat) := by
      rw [hpw]
      have hpos := natCast_pos' (Nat.two_pow_pos 25)
      have h1 : (M : Rat) < ((y1 + 1 : Nat) : Rat) * ((2 ^ 25 : Nat) : Rat) := by
        exact_mod_cast (by
          have : M < (y1 + 1) * 2 ^ 25 := by rw [hM_eq, Nat.add_mul, Nat.one_mul]; omega
          exact this)
      have h2 := (Rat.mul_lt_mul_right (Rat.inv_pos.2 hpos)).2 h1
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at h2
      exact_mod_cast h2
    exact rat_floor_eq_of_bounds (by exact_mod_cast hlo) hhi
  obtain ⟨hy1_fin, hy1_v⟩ := ofInt_exact_nat (m := y1) (by omega)
  have hm2_diff : (F64.mul m1 (F64.ofBits 0x41b0000000000000)).toRat + -(F64.ofInt y1).toRat =
      (r1 : Rat) * pw (-25) := by
    rw [ha_v, hy1_v]
    have h1 : (y1 : Rat) = ((y1 * 2 ^ 25 : Nat) : Rat) * pw (-25) := by
      rw [Rat.natCast_mul, Rat.mul_assoc, ← pw_natCast, ← pw_add,
        show ((25 : Nat) : Int) + -25 = 0 by omega, pw_zero, Rat.mul_one]
    rw [h1, hM_eq, Rat.natCast_add]
    grind
  have hx1_0 : hashRotate 0 28 = 0 := hashRotate_zero_lt 28
  have hy1_mod : ¬ (hashModulus ≤ y1) := by rw [hashModulus_val]; omega
  by_cases hr1_0 : r1 = 0
  · have hm2_zero : (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1)).isZero = true := by
      unfold F64.sub
      rw [add_of_finite ha_fin (by rw [neg_isFinite]; exact hy1_fin), toRat_neg]
      have h0 : (F64.mul m1 (F64.ofBits 0x41b0000000000000)).toRat + -(F64.ofInt y1).toRat = 0 := by
        rw [hm2_diff, hr1_0]; simp
      rw [ite_eq_left h0]; exact zero_isZero _
    have hloop_eq : hashLoop 4 m1 e0 0 = (e0 - 28, y1) := by
      unfold hashLoop
      simp only [hm1_nz, Bool.false_eq_true, ↓reduceIte, hx1_0, Nat.zero_add, hy1_fl, Int.toNat_natCast,
        hy1_mod]
      unfold hashLoop
      simp only [hm2_zero, ↓reduceIte]
    rw [hloop_eq]
    refine ⟨by rw [hashModulus_val]; omega, ?_⟩
    have hM_y1 : M = y1 * 2 ^ 25 := by rw [hM_eq, hr1_0, Nat.add_zero]
    calc (y1 : Rat) * pw (e0 - 28)
        = (y1 : Rat) * (pw 25 * pw (e0 - 53)) := by
            rw [← pw_add, show (25 : Int) + (e0 - 53) = e0 - 28 by omega]
      _ = ((y1 : Rat) * ((2 ^ 25 : Nat) : Rat)) * pw (e0 - 53) := by
            rw [← Rat.mul_assoc, show ((2 ^ 25 : Nat) : Rat) = pw 25 from (pw_natCast 25).symm]
      _ = (M : Rat) * pw (e0 - 53) := by rw [← Rat.natCast_mul, ← hM_y1]
  · have hr1_pos : 0 < r1 := by omega
    obtain ⟨hm2_fin, hm2_nz, hm2_s, hm2_v⟩ :
        (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1)).isFinite = true ∧
        (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1)).isZero = false ∧
        (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1)).sign = false ∧
        (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1)).toRat =
          (r1 : Rat) * pw (-25) := by
      unfold F64.sub
      rw [add_of_finite ha_fin (by rw [neg_isFinite]; exact hy1_fin), toRat_neg, hm2_diff]
      have hpos := Rat.mul_pos (natCast_pos' hr1_pos) (pw_pos (-25))
      rw [ite_eq_right (by grind : (r1 : Rat) * pw (-25) ≠ 0)]
      exact ofRat_dyadic_exact_pos hr1_pos (by omega) (by omega) (by omega)
    -- Step 2
    obtain ⟨hb_fin, _, hb_s, hb_v⟩ := mul_pw28_exact hm2_fin hr1_pos (by omega) hm2_v (by omega) (by omega)
    rw [show (-25 : Int) + 28 = 3 by omega] at hb_v
    let y2 := r1 * 8
    have hy2_lt : y2 < 2 ^ 28 := by omega
    have hb_nat : (F64.mul (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1))
        (F64.ofBits 0x41b0000000000000)).toRat = (y2 : Rat) := by
      rw [hb_v, show (3 : Int) = ((3 : Nat) : Int) from rfl, pw_natCast]
      simp [y2, Rat.natCast_mul]
    have hy2_fl : (F64.mul (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1))
        (F64.ofBits 0x41b0000000000000)).truncInt = (y2 : Int) :=
      truncInt_of_nat_val hb_fin hb_s hb_nat
    obtain ⟨hy2_fin, hy2_v⟩ := ofInt_exact_nat (m := y2) (by omega)
    have hm3_zero : (F64.sub (F64.mul (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1))
        (F64.ofBits 0x41b0000000000000)) (F64.ofInt y2)).isZero = true := by
      change (F64.add (F64.mul (F64.sub (F64.mul m1 (F64.ofBits 0x41b0000000000000)) (F64.ofInt y1))
        (F64.ofBits 0x41b0000000000000)) (F64.ofInt y2).neg).isZero = true
      rw [add_of_finite hb_fin (by rw [neg_isFinite]; exact hy2_fin), toRat_neg, hb_nat, hy2_v]
      have h0 : (y2 : Rat) + -(y2 : Rat) = 0 := by grind
      rw [ite_eq_left h0]; exact zero_isZero _
    have hrot_y1 : hashRotate y1 28 = y1 * 2 ^ 28 := by
      have h1 := (hashRotate_spec (show y1 < hashModulus by rw [hashModulus_val]; omega) (by omega : 28 < 61)).2
      rw [h1, Nat.mod_eq_of_lt (by rw [hashModulus_val]; omega)]
    have hx2_lt : y1 * 2 ^ 28 + y2 < hashModulus := by rw [hashModulus_val]; omega
    have hx2_mod : ¬ (hashModulus ≤ y1 * 2 ^ 28 + y2) := by omega
    have hloop_eq : hashLoop 4 m1 e0 0 = (e0 - 28 - 28, y1 * 2 ^ 28 + y2) := by
      rw [hashLoop]; simp only [hm1_nz, Bool.false_eq_true, ↓reduceIte, hx1_0, Nat.zero_add, hy1_fl,
        Int.toNat_natCast, hy1_mod]
      rw [hashLoop]; simp only [hm2_nz, Bool.false_eq_true, ↓reduceIte, hrot_y1, hy2_fl,
        Int.toNat_natCast, hx2_mod]
      rw [hashLoop]; simp only [hm3_zero, ↓reduceIte]
    rw [hloop_eq]
    refine ⟨hx2_lt, ?_⟩
    have hx2_val : y1 * 2 ^ 28 + y2 = M * 8 := by omega
    calc ((y1 * 2 ^ 28 + y2 : Nat) : Rat) * pw (e0 - 28 - 28)
        = (M : Rat) * (((8 : Nat) : Rat) * pw (e0 - 28 - 28)) := by
            rw [hx2_val, Rat.natCast_mul, Rat.mul_assoc]
      _ = (M : Rat) * (pw 3 * pw (e0 - 28 - 28)) := by
            rw [show ((8 : Nat) : Rat) = pw 3 by
              rw [show (3 : Int) = ((3 : Nat) : Int) from rfl, pw_natCast]]
      _ = (M : Rat) * pw (e0 - 53) := by rw [← pw_add]; congr 2; omega

theorem floatHashNumericTower_proven : FloatHashNumericTower := by
  intro x hx
  by_cases hz : x.isZero = true
  · refine ⟨0, by rw [eq_zero_of_isZero hz, zero_hash], by decide, Or.inl ?_⟩
    rw [toRat_of_isZero hz]; simp
  · have hz' : x.isZero = false := by cases hc : x.isZero <;> simp_all
    let xa := if x.sign then x.neg else x
    have hxa_fin : xa.isFinite = true := by cases hs : x.sign <;> simp [xa, hs, hx, neg_isFinite]
    have hxa_nz : xa.isZero = false := by cases hs : x.sign <;> simp [xa, hs, hz', neg_isZero]
    have hxa_s : xa.sign = false := by
      cases hs : x.sign
      · simp [xa, hs]
      · simp only [xa, hs, ↓reduceIte]; rw [(neg_fields x).1, hs]; rfl
    have hxa_v : xa.toRat = (xa.mant : Rat) * pw xa.lsbExp := by
      rw [toRat_of_finite hxa_fin, hxa_s]; simp
    have hm_pos : 0 < xa.mant := mant_pos_of_not_zero hxa_nz
    have hm_lt : xa.mant < 2 ^ 53 := mant_lt xa
    have hlog_le : Nat.log2 xa.mant + 1 ≤ 53 := by
      apply Classical.byContradiction; intro hc
      have h1 : 2 ^ 53 ≤ 2 ^ Nat.log2 xa.mant := Nat.pow_le_pow_right (by omega) (by omega)
      have h2 := Nat.log2_self_le (by omega : xa.mant ≠ 0)
      omega
    obtain ⟨he0, hm0_fin, hm0_s, hm0_v⟩ := frexp_of_dyadic hxa_fin hxa_s hm_pos hxa_v
    let M : Nat := xa.mant * 2 ^ (53 - (Nat.log2 xa.mant + 1))
    have hM0 : 0 < M := Nat.mul_pos hm_pos (Nat.two_pow_pos _)
    have hM_lt : M < 2 ^ 53 := by
      have h1 : xa.mant < 2 ^ (Nat.log2 xa.mant + 1) := Nat.lt_log2_self
      calc M < 2 ^ (Nat.log2 xa.mant + 1) * 2 ^ (53 - (Nat.log2 xa.mant + 1)) :=
              Nat.mul_lt_mul_of_pos_right h1 (Nat.two_pow_pos _)
        _ = 2 ^ 53 := by rw [← Nat.pow_add, Nat.add_sub_cancel' hlog_le]
    have hm0_vM : (F64.frexp xa).1.toRat = (M : Rat) * pw (-53) := by
      rw [hm0_v]
      simp only [M, Rat.natCast_mul]
      rw [Rat.mul_assoc, ← pw_natCast, ← pw_add]
      congr 2; omega
    have hM_eq_xa : (M : Rat) * pw ((F64.frexp xa).2 - 53) = Rat.abs x.toRat := by
      rw [he0]
      have h1 : (M : Rat) * pw (xa.lsbExp + ↑(Nat.log2 xa.mant + 1) - 53) = xa.toRat := by
        rw [hxa_v]; simp only [M, Rat.natCast_mul]
        rw [Rat.mul_assoc, ← pw_natCast, ← pw_add]
        congr 2; omega
      rw [h1]
      cases hs : x.sign
      · simp only [xa, hs, Bool.false_eq_true, ↓reduceIte]
        exact (abs_of_nonneg (by rw [toRat_of_finite hx, hs]; simpa using mantVal_nonneg x)).symm
      · simp only [xa, hs, ↓reduceIte, toRat_neg]
        have hnp : x.toRat ≤ 0 := by rw [toRat_of_finite hx, hs]; simp only [↓reduceIte]; have := mantVal_nonneg x; grind
        exact (abs_of_nonpos hnp).symm
    obtain ⟨hx_loop_lt, hx_loop_v⟩ := hashLoop_spec hm0_fin hm0_s hM0 hM_lt hm0_vM
    rw [hM_eq_xa] at hx_loop_v
    have hx_ne : x.toRat ≠ 0 := by
      intro h0
      have := (isZero_iff_toRat hx).2 h0
      rw [hz'] at this; cases this
    have hneg_mant : x.neg.mant = x.mant := by
      unfold F64.mant; rw [(neg_fields x).2.1, (neg_fields x).2.2]
    have hneg_lsb : x.neg.lsbExp = x.lsbExp := by
      unfold F64.lsbExp; rw [(neg_fields x).2.1]
    have hfrexp_sym : F64.frexp x = (if x.sign then (F64.frexp xa).1.neg else (F64.frexp xa).1, (F64.frexp xa).2) := by
      cases hs : x.sign
      · simp [xa, hs]
      · simp only [xa, hs, ↓reduceIte]
        have hfx : F64.frexp x = (ofRat (-mkRat x.mant (2 ^ (Nat.log2 x.mant + 1))),
            x.lsbExp + ((Nat.log2 x.mant + 1 : Nat) : Int)) := by simp [F64.frexp, hx, hz', hs]
        have hfxn : F64.frexp x.neg = (ofRat (mkRat x.mant (2 ^ (Nat.log2 x.mant + 1))),
            x.lsbExp + ((Nat.log2 x.mant + 1 : Nat) : Int)) := by
          simp [F64.frexp, neg_isFinite, hx, neg_isZero, hz', (neg_fields x).1, hs, hneg_mant, hneg_lsb]
        rw [hfx, hfxn]
        congr 1
        apply ofRat_neg_eq
        have hpos : (0 : Rat) < mkRat x.mant (2 ^ (Nat.log2 x.mant + 1)) := by
          rw [Rat.mkRat_eq_div, Rat.div_def]
          exact Rat.mul_pos (natCast_pos' (mant_pos_of_not_zero hz'))
            (Rat.inv_pos.2 (natCast_pos' (Nat.two_pow_pos _)))
        grind
    have hsign_m1 : (if F64.lt (F64.frexp x).1 d0 then ((-1 : Int), (F64.frexp x).1.neg) else (1, (F64.frexp x).1)) =
        (if x.sign then (-1 : Int) else 1, (F64.frexp xa).1) := by
      rw [hfrexp_sym]
      cases hs : x.sign
      · simp only [Bool.false_eq_true, ↓reduceIte, not_lt_d0_of_pos hm0_fin hm0_s]
      · simp only [↓reduceIte]
        have hnz : (F64.frexp xa).1.isZero = false := by
          cases hc : (F64.frexp xa).1.isZero
          · rfl
          · rw [toRat_of_isZero hc] at hm0_vM
            have := Rat.mul_pos (natCast_pos' hM0) (pw_pos (-53)); grind
        have hlt := lt_d0_of_neg (by rw [neg_isFinite]; exact hm0_fin)
          (by rw [(neg_fields _).1, hm0_s]; rfl) (by rw [neg_isZero]; exact hnz)
        simp only [hlt, ↓reduceIte, neg_neg]
    let r := hashLoop 4 (F64.frexp xa).1 (F64.frexp xa).2 0
    let e' : Nat := if 0 ≤ r.1 then (r.1 % hashBits).toNat
      else (hashBits : Int).toNat - 1 - ((-1 - r.1) % hashBits).toNat
    let x1 := hashRotate r.2 e'
    have hx1_raw := hash_congr_of_dyadic hx_loop_lt hx_loop_v
    have hx1_lt : x1 < hashModulus := hx1_raw.1
    have hx1_cong : (x1 * x.toRat.den) % hashModulus = x.toRat.num.natAbs % hashModulus := hx1_raw.2.1
    have hx1_pos : 0 < x1 := hx1_raw.2.2 hx_ne
    have hhash_eq : float_hash x = some (toSigned64 (
        let x2 := if x.sign then (2 ^ 64 - x1) % 2 ^ 64 else x1
        if x2 = 2 ^ 64 - 1 then 2 ^ 64 - 2 else x2)) := by
      unfold float_hash _Py_HashDouble
      simp only [hx, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      have hfst : (F64.frexp x).2 = (F64.frexp xa).2 := by rw [hfrexp_sym]
      simp only [hsign_m1, hfst]
      cases x.sign <;> rfl
    rw [hhash_eq]
    cases hs : x.sign
    · simp only [Bool.false_eq_true, ↓reduceIte]
      have hx1_lt61 : x1 < 2 ^ 61 - 1 := by rw [hashModulus_val] at hx1_lt; exact hx1_lt
      have hne_max : x1 ≠ 2 ^ 64 - 1 := by omega
      have hlt63 : x1 < 2 ^ 63 := by omega
      simp only [hne_max, ↓reduceIte, toSigned64, hlt63]
      exact ⟨x1, rfl, by omega, Or.inl (by simpa using hx1_cong)⟩
    · simp only [↓reduceIte]
      have hx1_lt61 : x1 < 2 ^ 61 - 1 := by rw [hashModulus_val] at hx1_lt; exact hx1_lt
      have hmod64 : (2 ^ 64 - x1) % 2 ^ 64 = 2 ^ 64 - x1 := Nat.mod_eq_of_lt (by omega)
      rw [hmod64]
      by_cases h1 : x1 = 1
      · have hmax : 2 ^ 64 - x1 = 2 ^ 64 - 1 := by omega
        refine ⟨-2, ?_, by decide, Or.inr ⟨rfl, ?_⟩⟩
        · simp [hmax, toSigned64]
        · rw [h1, Nat.one_mul] at hx1_cong; exact hx1_cong
      · have hne_max : 2 ^ 64 - x1 ≠ 2 ^ 64 - 1 := by omega
        have hge63 : ¬ (2 ^ 64 - x1 < 2 ^ 63) := by omega
        refine ⟨-(x1 : Int), ?_, by omega, Or.inl (by simpa using hx1_cong)⟩
        simp only [hne_max, ↓reduceIte, toSigned64, hge63]
        exact congrArg some (by omega)

/-! ## 4. `float-hex-roundtrip` -/

private theorem d16_facts : d16.isFinite = true ∧ d16.toRat = 16 := by
  exact ⟨by decide +kernel, by decide +kernel⟩

private theorem char_from_hex_lt16 {d : Nat} (hd : d < 16) :
    hex_from_char (char_from_hex d).toNat = some d := by
  match d with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 => rfl
  | _ + 16 => omega

private theorem isHex_char_from_hex {d : Nat} (hd : d < 16) :
    isHex (char_from_hex d).toNat = true := by
  unfold isHex; rw [char_from_hex_lt16 hd]; rfl

private theorem isSpace_char_from_hex {d : Nat} (hd : d < 16) :
    isSpace (char_from_hex d).toNat = false := by
  match d with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 => rfl
  | _ + 16 => omega

private theorem digitChar_toNat {d : Nat} (hd : d < 10) :
    (Nat.digitChar d).toNat = 48 + d := by
  match d with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 => rfl
  | _ + 10 => omega

private theorem toDigitsCore_10_append : ∀ fuel n : Nat, ∀ acc : List Char,
    n < fuel → Nat.toDigitsCore 10 fuel n acc = Nat.toDigitsCore 10 fuel n [] ++ acc := by
  intro fuel
  induction fuel with
  | zero => intro n _ h; omega
  | succ f ih =>
    intro n acc h
    simp only [Nat.toDigitsCore]
    split
    · rfl
    · rename_i hne
      have hlt : n / 10 < f := by omega
      rw [ih (n / 10) (Nat.digitChar (n % 10) :: acc) hlt,
          ih (n / 10) [Nat.digitChar (n % 10)] hlt, List.append_assoc]
      rfl

private theorem toDigitsCore_10_spec : ∀ fuel n : Nat,
    n < fuel →
    let ds := (Nat.toDigitsCore 10 fuel n []).map Char.toNat
    ds ≠ [] ∧
    (∀ c ∈ ds, isDigit c = true) ∧
    ds.foldl (fun acc c => 10 * acc + (c - 48)) 0 = n := by
  intro fuel
  induction fuel with
  | zero => intro n h; omega
  | succ f ih =>
    intro n h
    simp only [Nat.toDigitsCore]
    split
    · rename_i h0
      have hlt10 : n < 10 := by omega
      have hmod : n % 10 = n := Nat.mod_eq_of_lt hlt10
      simp only [List.map_cons, List.map_nil, hmod, digitChar_toNat hlt10, List.foldl_cons,
        List.foldl_nil]
      refine ⟨by simp, ?_, by omega⟩
      intro c hc; simp at hc; subst hc; unfold isDigit; simp; omega
    · rename_i hne
      have hlt : n / 10 < f := by omega
      have hmod_lt : n % 10 < 10 := Nat.mod_lt n (by omega)
      rw [toDigitsCore_10_append f (n / 10) [Nat.digitChar (n % 10)] hlt, List.map_append]
      simp only [List.map_cons, List.map_nil, digitChar_toNat hmod_lt]
      obtain ⟨hne', hdig', hfold'⟩ := ih (n / 10) hlt
      refine ⟨by simp, ?_, ?_⟩
      · intro c hc
        rcases List.mem_append.1 hc with h1 | h2
        · exact hdig' c h1
        · simp at h2; subst h2; unfold isDigit; simp; omega
      · rw [List.foldl_append, hfold', List.foldl_cons, List.foldl_nil]
        have := Nat.div_add_mod n 10
        omega

private theorem nat_toString_digits (n : Nat) :
    let ds := (intToDecimal n).toList.map Char.toNat
    ds ≠ [] ∧
    (∀ c ∈ ds, isDigit c = true) ∧
    ds.foldl (fun acc c => 10 * acc + (c - 48)) 0 = n := by
  have heq : (intToDecimal n).toList = Nat.toDigitsCore 10 (n + 1) n [] := by
    show (Nat.repr n).toList = _
    simp [Nat.repr, Nat.toDigits]
  dsimp only
  rw [heq]
  exact toDigitsCore_10_spec (n + 1) n (by omega)

private theorem scan_spec {s : List Nat} {p : Nat → Bool} :
    ∀ fuel i k : Nat, i ≤ k → k - i < fuel →
      (∀ j, i ≤ j → j < k → p (at_ s j) = true) →
      p (at_ s k) = false →
      scan s p fuel i = k := by
  intro fuel
  induction fuel with
  | zero => intro i k _ hf; omega
  | succ f ih =>
    intro i k hik hf hall hend
    unfold scan
    by_cases heq : i = k
    · subst heq; simp [hend]
    · have hlt : i < k := by omega
      simp only [hall i (by omega) hlt, ↓reduceIte]
      exact ih (i + 1) k (by omega) (by omega) (fun j h1 h2 => hall j (by omega) h2) hend

private theorem at_append_left {a b : List Nat} {i : Nat} (hi : i < a.length) :
    at_ (a ++ b) i = at_ a i := by
  unfold at_; simp [List.getD_eq_getElem?_getD, List.getElem?_append_left hi]

private theorem at_append_right {a b : List Nat} {i : Nat} (hi : a.length ≤ i) :
    at_ (a ++ b) i = at_ b (i - a.length) := by
  unfold at_; simp [List.getD_eq_getElem?_getD, List.getElem?_append_right hi]

private theorem at_len {s : List Nat} : at_ s s.length = 0 := by
  unfold at_; simp [List.getD_eq_getElem?_getD]

private def hexNibbleList : Nat → Nat → List Char
  | 0, _ => []
  | n + 1, r => char_from_hex ((r / 16 ^ n) % 16) :: hexNibbleList n (r % 16 ^ n)

private theorem hexNibbleList_length (n r : Nat) : (hexNibbleList n r).length = n := by
  induction n generalizing r with
  | zero => rfl
  | succ n ih => simp [hexNibbleList, ih]

private theorem hexNibbleList_all_hex (n r : Nat) :
    ∀ c ∈ hexNibbleList n r, isHex c.toNat = true := by
  induction n generalizing r with
  | zero => intro c hc; cases hc
  | succ n ih =>
    intro c hc
    simp only [hexNibbleList, List.mem_cons] at hc
    rcases hc with rfl | h
    · exact isHex_char_from_hex (Nat.mod_lt _ (by omega))
    · exact ih _ c h

private theorem hexNibbleList_getD (n r j : Nat) (hj : j < n) :
    (hexNibbleList n r).getD (n - 1 - j) '?' = char_from_hex ((r / 16 ^ j) % 16) := by
  induction n generalizing r j with
  | zero => omega
  | succ n ih =>
    simp only [hexNibbleList]
    by_cases htop : j = n
    · subst htop; simp [Nat.sub_self]
    · have hlt : j < n := by omega
      have hidx : n + 1 - 1 - j = (n - 1 - j) + 1 := by omega
      rw [hidx, List.getD_cons_succ, ih (r % 16 ^ n) j hlt]
      have hpow : 16 ^ n = 16 ^ j * 16 ^ (n - j) := by
        rw [← Nat.pow_add, Nat.add_sub_cancel' (by omega)]
      have hmod : (r % 16 ^ n) / 16 ^ j = (r / 16 ^ j) % 16 ^ (n - j) := by
        rw [hpow]
        have hpos : 0 < 16 ^ j := Nat.pow_pos (by omega)
        have hpos2 : 0 < 16 ^ (n - j) := Nat.pow_pos (by omega)
        let q := r / 16 ^ j
        let rem := r % 16 ^ j
        have hr_eq : r = q * 16 ^ j + rem := by
          have := Nat.div_add_mod r (16 ^ j); rw [Nat.mul_comm] at this; exact this.symm
        have hrem_lt : rem < 16 ^ j := Nat.mod_lt r hpos
        let q2 := q / 16 ^ (n - j)
        let q1 := q % 16 ^ (n - j)
        have hq_eq : q = q2 * 16 ^ (n - j) + q1 := by
          have := Nat.div_add_mod q (16 ^ (n - j)); rw [Nat.mul_comm] at this; exact this.symm
        have hq1_lt : q1 < 16 ^ (n - j) := Nat.mod_lt q hpos2
        have hr2 : r = q2 * (16 ^ j * 16 ^ (n - j)) + (q1 * 16 ^ j + rem) := by
          calc r = (q2 * 16 ^ (n - j) + q1) * 16 ^ j + rem := by rw [hr_eq, hq_eq]
            _ = q2 * (16 ^ (n - j) * 16 ^ j) + q1 * 16 ^ j + rem := by rw [Nat.add_mul, Nat.mul_assoc]
            _ = q2 * (16 ^ j * 16 ^ (n - j)) + (q1 * 16 ^ j + rem) := by
                  rw [Nat.mul_comm (16 ^ (n - j)), Nat.add_assoc]
        have hsmall : q1 * 16 ^ j + rem < 16 ^ j * 16 ^ (n - j) := by
          calc q1 * 16 ^ j + rem < q1 * 16 ^ j + 16 ^ j := by omega
            _ = (q1 + 1) * 16 ^ j := by rw [Nat.add_mul, Nat.one_mul]
            _ ≤ 16 ^ (n - j) * 16 ^ j := Nat.mul_le_mul_right _ (by omega)
            _ = 16 ^ j * 16 ^ (n - j) := Nat.mul_comm _ _
        calc (r % (16 ^ j * 16 ^ (n - j))) / 16 ^ j
            = ((q2 * (16 ^ j * 16 ^ (n - j)) + (q1 * 16 ^ j + rem)) % (16 ^ j * 16 ^ (n - j))) / 16 ^ j := by
                rw [← hr2]
          _ = (q1 * 16 ^ j + rem) / 16 ^ j := by
                rw [Nat.mul_comm q2, Nat.mul_add_mod, Nat.mod_eq_of_lt hsmall]
          _ = q1 := by
                rw [Nat.mul_comm q1, Nat.mul_add_div hpos, Nat.div_eq_of_lt hrem_lt, Nat.add_zero]
          _ = (r / 16 ^ j) % 16 ^ (n - j) := rfl
      have hmod_final : (r % 16 ^ n) / 16 ^ j % 16 = r / 16 ^ j % 16 := by
        rw [hmod]
        have hdvd : 16 ∣ 16 ^ (n - j) := ⟨16 ^ (n - j - 1), by
          have hk : 16 ^ (n - j) = 16 ^ (1 + (n - j - 1)) := congrArg (16 ^ ·) (by omega)
          rw [hk, Nat.pow_add, Nat.pow_one]⟩
        exact Nat.mod_mod_of_dvd _ hdvd
      exact congrArg char_from_hex hmod_final

private theorem hexDigits_spec : ∀ n r : Nat, ∀ f : F64,
    n ≤ 13 → r < 16 ^ n → f.isFinite = true → f.sign = false →
    f.toRat = (r : Rat) * pw (-(4 * (n : Int))) →
    hexDigits n f = hexNibbleList n r := by
  intro n
  have hpow16 : ∀ k : Nat, ((16 ^ k : Nat) : Rat) = pw (4 * (k : Int)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ihk =>
      rw [Nat.pow_succ, Rat.natCast_mul, ihk,
        show ((16 : Nat) : Rat) = pw 4 by rw [show (4 : Int) = ((4 : Nat) : Int) from rfl, pw_natCast],
        ← pw_add]
      exact congrArg pw (by omega)
  have d16_sign : d16.sign = false := by decide +kernel
  induction n with
  | zero => intro r f _ _ _ _ _; rfl
  | succ n ih =>
    intro r f hn hr hf hs hv
    have h16n_pos : 0 < 16 ^ n := Nat.pow_pos (by omega)
    have hr_lt53 : r < 2 ^ 53 := by
      have h1 : 16 ^ (n + 1) ≤ 16 ^ 13 := Nat.pow_le_pow_right (by omega) hn
      have h2 : 16 ^ 13 < 2 ^ 53 := by decide +kernel
      omega
    have hm1_spec : (F64.mul f d16).isFinite = true ∧
        (F64.mul f d16).sign = false ∧
        (F64.mul f d16).toRat = (r : Rat) * pw (-(4 * (n : Int))) := by
      rw [mul_of_finite hf d16_facts.1, hv, d16_facts.2]
      have h16_pw : (16 : Rat) = pw 4 := by
        rw [show (4 : Int) = ((4 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
      have hprod : ((r : Rat) * pw (-(4 * ((n + 1 : Nat) : Int)))) * 16 =
          (r : Rat) * pw (-(4 * (n : Int))) := by
        calc ((r : Rat) * pw (-(4 * ((n + 1 : Nat) : Int)))) * 16
            = (r : Rat) * (pw (-(4 * ((n + 1 : Nat) : Int))) * pw 4) := by
                rw [h16_pw, Rat.mul_assoc]
          _ = (r : Rat) * pw (-(4 * ((n + 1 : Nat) : Int)) + 4) := by rw [← pw_add]
          _ = (r : Rat) * pw (-(4 * (n : Int))) := congrArg ((r : Rat) * pw ·) (by omega)
      rw [hprod]
      by_cases hr0 : r = 0
      · subst hr0
        simp only [show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, ↓reduceIte, hs, d16_sign]
        exact ⟨zero_isFinite _, zero_sign false, zero_toRat _⟩
      · have hpos : 0 < (r : Rat) * pw (-(4 * (n : Int))) :=
          Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
        rw [ite_eq_right (by grind : (r : Rat) * pw (-(4 * (n : Int))) ≠ 0)]
        obtain ⟨a, _, c, d⟩ := ofRat_dyadic_exact_pos (m := r) (e := -(4 * (n : Int)))
          (by omega) hr_lt53 (by omega) (by omega)
        exact ⟨a, c, d⟩
    let k := r / 16 ^ n
    let rem := r % 16 ^ n
    have hr_eq : r = k * 16 ^ n + rem := by
      have := Nat.div_add_mod r (16 ^ n); rw [Nat.mul_comm] at this; exact this.symm
    have hrem_lt : rem < 16 ^ n := Nat.mod_lt r h16n_pos
    have hk_lt16 : k < 16 := by
      apply Nat.div_lt_of_lt_mul
      simpa [Nat.pow_succ, Nat.mul_comm] using hr
    have hk_fl : (F64.mul f d16).truncInt = (k : Int) := by
      unfold F64.truncInt F64.floorInt
      simp only [hm1_spec.2.1, Bool.false_eq_true, ↓reduceIte, hm1_spec.2.2]
      have hpw : pw (-(4 * (n : Int))) = ((16 ^ n : Nat) : Rat)⁻¹ := by
        rw [pw_neg, ← hpow16 n]
      have hpos := natCast_pos' h16n_pos
      have hlo : (k : Rat) ≤ (r : Rat) * pw (-(4 * (n : Int))) := by
        rw [hpw]
        have h1 : (k : Rat) * ((16 ^ n : Nat) : Rat) ≤ (r : Rat) := by
          exact_mod_cast (by rw [hr_eq]; omega : k * 16 ^ n ≤ r)
        have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (Rat.inv_pos.2 hpos))
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at h2
        exact h2
      have hhi : (r : Rat) * pw (-(4 * (n : Int))) < ((k + 1 : Int) : Rat) := by
        rw [hpw]
        have h1 : (r : Rat) < ((k + 1 : Nat) : Rat) * ((16 ^ n : Nat) : Rat) := by
          exact_mod_cast (by rw [hr_eq, Nat.add_mul, Nat.one_mul]; omega : r < (k + 1) * 16 ^ n)
        have h2 := (Rat.mul_lt_mul_right (Rat.inv_pos.2 hpos)).2 h1
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at h2
        exact_mod_cast h2
      exact rat_floor_eq_of_bounds (by exact_mod_cast hlo) hhi
    obtain ⟨hk_fin, hk_v⟩ := ofInt_exact_nat (m := k) (by omega)
    have hdiff : (F64.mul f d16).toRat + -(F64.ofInt k).toRat =
        (rem : Rat) * pw (-(4 * (n : Int))) := by
      rw [hm1_spec.2.2, hk_v]
      have h1 : (k : Rat) = ((k * 16 ^ n : Nat) : Rat) * pw (-(4 * (n : Int))) := by
        rw [Rat.natCast_mul, hpow16 n, Rat.mul_assoc, ← pw_add,
          show (4 * (n : Int)) + -(4 * (n : Int)) = 0 by omega, pw_zero, Rat.mul_one]
      rw [h1, hr_eq, Rat.natCast_add]; grind
    have hsub_spec : (F64.sub (F64.mul f d16) (F64.ofInt k)).isFinite = true ∧
        (F64.sub (F64.mul f d16) (F64.ofInt k)).sign = false ∧
        (F64.sub (F64.mul f d16) (F64.ofInt k)).toRat = (rem : Rat) * pw (-(4 * (n : Int))) := by
      change (F64.add (F64.mul f d16) (F64.ofInt k).neg).isFinite = true ∧
        (F64.add (F64.mul f d16) (F64.ofInt k).neg).sign = false ∧
        (F64.add (F64.mul f d16) (F64.ofInt k).neg).toRat = (rem : Rat) * pw (-(4 * (n : Int)))
      rw [add_of_finite hm1_spec.1 (by rw [neg_isFinite]; exact hk_fin), toRat_neg, hdiff]
      by_cases hrem0 : rem = 0
      · rw [hrem0]
        simp only [show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, ↓reduceIte, hm1_spec.2.1,
          Bool.false_and]
        exact ⟨zero_isFinite _, zero_sign false, zero_toRat _⟩
      · have hpos : 0 < (rem : Rat) * pw (-(4 * (n : Int))) :=
          Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
        rw [ite_eq_right (by grind : (rem : Rat) * pw (-(4 * (n : Int))) ≠ 0)]
        have hrem_lt53 : rem < 2 ^ 53 := by
          have := Nat.pow_le_pow_right (by omega : 1 ≤ 16) (by omega : n ≤ 13)
          have : 16 ^ 13 < 2 ^ 53 := by decide +kernel
          omega
        obtain ⟨a, _, c, d⟩ := ofRat_dyadic_exact_pos (m := rem) (e := -(4 * (n : Int)))
          (by omega) hrem_lt53 (by omega) (by omega)
        exact ⟨a, c, d⟩
    simp only [hexDigits, hexNibbleList, hk_fl, Int.toNat_natCast]
    have hk_mod : r / 16 ^ n % 16 = k := Nat.mod_eq_of_lt hk_lt16
    rw [hk_mod]
    have hrec := ih rem (F64.sub (F64.mul f d16) (F64.ofInt k)) (by omega) hrem_lt
      hsub_spec.1 hsub_spec.2.1 hsub_spec.2.2
    exact congrArg (char_from_hex k :: ·) hrec

private def hexValAux (dig : Nat → Nat) : Nat → Nat → Nat → Nat
  | 0, _, acc => acc
  | n + 1, i, acc => hexValAux dig n (i - 1) (16 * acc + dig i)

private theorem hexValAux_mono (dig : Nat → Nat) :
    ∀ n i acc : Nat, acc ≤ hexValAux dig n i acc := by
  intro n
  induction n with
  | zero => intro _ _; exact Nat.le_refl _
  | succ n ih =>
    intro i acc
    exact Nat.le_trans (by omega : acc ≤ 16 * acc + dig i) (ih (i - 1) _)

private theorem ofInt_nat_sign_false {m : Nat} (hm : m < 2 ^ 53) :
    (F64.ofInt m).sign = false := by
  by_cases hm0 : m = 0
  · subst hm0; decide +kernel
  · obtain ⟨_, _, hs, _⟩ := ofRat_dyadic_exact_pos (m := m) (e := 0) (by omega) hm (by omega) (by omega)
    simp only [pw_zero, Rat.mul_one] at hs
    exact hs

private theorem hexAccum_eq_ofInt (dig : Nat → Nat) :
    ∀ n i acc : Nat,
      hexValAux dig n i acc < 2 ^ 53 →
      (∀ j, j ≤ i → dig j < 16) →
      hexAccum dig n i (F64.ofInt acc) = F64.ofInt (hexValAux dig n i acc) := by
  intro n
  induction n with
  | zero => intro _ _ _ _; rfl
  | succ n ih =>
    intro i acc hlt hdig
    have hstep_le : 16 * acc + dig i ≤ hexValAux dig n (i - 1) (16 * acc + dig i) :=
      hexValAux_mono dig n (i - 1) _
    have hstep_lt : 16 * acc + dig i < 2 ^ 53 := by
      simp only [hexValAux] at hlt; omega
    have hacc_lt : acc < 2 ^ 53 := by omega
    obtain ⟨hacc_fin, hacc_v⟩ := ofInt_exact_nat hacc_lt
    obtain ⟨hd_fin, hd_v⟩ := ofInt_exact_nat (m := dig i) (by have := hdig i (by omega); omega)
    have hmul_eq : (F64.mul d16 (F64.ofInt acc)).isFinite = true ∧
        (F64.mul d16 (F64.ofInt acc)).sign = false ∧
        (F64.mul d16 (F64.ofInt acc)).toRat = ((16 * acc : Nat) : Rat) := by
      rw [mul_of_finite d16_facts.1 hacc_fin, d16_facts.2, hacc_v]
      have hprod : (16 : Rat) * (acc : Rat) = ((16 * acc : Nat) : Rat) := by
        rw [Rat.natCast_mul]; rfl
      rw [hprod]
      by_cases ha0 : acc = 0
      · subst ha0; simp only [Nat.mul_zero, show ((0 : Nat) : Rat) = 0 from rfl, ↓reduceIte]
        exact ⟨zero_isFinite _, zero_sign false, zero_toRat _⟩
      · have hpos : (0 : Rat) < ((16 * acc : Nat) : Rat) := natCast_pos' (by omega)
        rw [ite_eq_right (by grind : ((16 * acc : Nat) : Rat) ≠ 0)]
        have := ofInt_exact_nat (m := 16 * acc) (by omega)
        exact ⟨this.1, ofInt_nat_sign_false (m := 16 * acc) (by omega), this.2⟩
    have hadd_eq : F64.add (F64.mul d16 (F64.ofInt acc)) (F64.ofInt (dig i)) =
        F64.ofInt ((16 * acc + dig i : Nat) : Int) := by
      rw [add_of_finite hmul_eq.1 hd_fin, hmul_eq.2.2, hd_v, ← Rat.natCast_add]
      by_cases h0 : 16 * acc + dig i = 0
      · rw [h0, hmul_eq.2.1, ofInt_nat_sign_false (m := dig i) (by have := hdig i (by omega); omega)]
        decide +kernel
      · have hne : ((16 * acc + dig i : Nat) : Rat) ≠ 0 := by
          have := natCast_pos' (show 0 < 16 * acc + dig i by omega); grind
        rw [ite_eq_right hne]; rfl
    unfold hexAccum hexValAux
    rw [hadd_eq]
    exact ih (i - 1) (16 * acc + dig i) hlt (fun j hj => hdig j (by omega))

private theorem hexValAux_nibbles (N : Nat) :
    ∀ n acc : Nat,
      hexValAux (fun j => (N / 16 ^ j) % 16) n (n - 1) acc = acc * 16 ^ n + N % 16 ^ n := by
  intro n
  induction n with
  | zero => intro acc; simp [hexValAux, Nat.mod_one]
  | succ n ih =>
    intro acc
    have h1 := ih (16 * acc + (N / 16 ^ n) % 16)
    have hstep : hexValAux (fun j => (N / 16 ^ j) % 16) (n + 1) n acc =
        hexValAux (fun j => (N / 16 ^ j) % 16) n (n - 1) (16 * acc + (N / 16 ^ n) % 16) := by
      simp [hexValAux]
    rw [show n + 1 - 1 = n by omega, hstep, h1]
    have hpos : 0 < 16 ^ n := Nat.pow_pos (by omega)
    have hmod_split : ((N / 16 ^ n) % 16) * 16 ^ n + N % 16 ^ n = N % 16 ^ (n + 1) := by
      let q := N / 16 ^ n
      let r := N % 16 ^ n
      have hN : N = q * 16 ^ n + r := by
        have := Nat.div_add_mod N (16 ^ n); rw [Nat.mul_comm] at this; exact this.symm
      have hr_lt : r < 16 ^ n := Nat.mod_lt N hpos
      have hq : q = (q / 16) * 16 + q % 16 := by
        have := Nat.div_add_mod q 16; rw [Nat.mul_comm] at this; exact this.symm
      have hq_lt : q % 16 < 16 := Nat.mod_lt q (by omega)
      have hpow : 16 ^ (n + 1) = 16 ^ n * 16 := Nat.pow_succ 16 n
      have hN' : N = ((q / 16) * 16 + q % 16) * 16 ^ n + r := by
        have htmp := hN; rw [hq] at htmp; exact htmp
      have hN2 : N = (q / 16) * (16 ^ n * 16) + ((q % 16) * 16 ^ n + r) := by
        calc N = ((q / 16) * 16 + q % 16) * 16 ^ n + r := hN'
          _ = (q / 16) * (16 * 16 ^ n) + (q % 16) * 16 ^ n + r := by rw [Nat.add_mul, Nat.mul_assoc]
          _ = (q / 16) * (16 ^ n * 16) + ((q % 16) * 16 ^ n + r) := by
                rw [Nat.mul_comm 16 (16 ^ n), Nat.add_assoc]
      have hsmall : (q % 16) * 16 ^ n + r < 16 ^ n * 16 := by
        calc (q % 16) * 16 ^ n + r < (q % 16) * 16 ^ n + 16 ^ n := by omega
          _ = (q % 16 + 1) * 16 ^ n := by rw [Nat.add_mul, Nat.one_mul]
          _ ≤ 16 * 16 ^ n := Nat.mul_le_mul_right _ (by omega)
          _ = 16 ^ n * 16 := Nat.mul_comm _ _
      calc ((N / 16 ^ n) % 16) * 16 ^ n + N % 16 ^ n
          = (q % 16) * 16 ^ n + r := rfl
        _ = ((q / 16) * (16 ^ n * 16) + ((q % 16) * 16 ^ n + r)) % (16 ^ n * 16) := by
              rw [Nat.mul_comm (q / 16), Nat.mul_add_mod, Nat.mod_eq_of_lt hsmall]
        _ = N % 16 ^ (n + 1) := by rw [← hN2, ← hpow]
    calc (16 * acc + (N / 16 ^ n) % 16) * 16 ^ n + N % 16 ^ n
        = acc * (16 * 16 ^ n) + (((N / 16 ^ n) % 16) * 16 ^ n + N % 16 ^ n) := by
            rw [Nat.add_mul, Nat.mul_comm 16 acc, Nat.mul_assoc, Nat.add_assoc]
      _ = acc * 16 ^ (n + 1) + N % 16 ^ (n + 1) := by
            rw [hmod_split, Nat.mul_comm 16 (16 ^ n), ← Nat.pow_succ]

private theorem dropLeadingZeros_spec (N : Nat) :
    ∀ n : Nat, 0 < N → N < 16 ^ n →
      let nd := dropLeadingZeros (fun j => (N / 16 ^ j) % 16) n
      1 ≤ nd ∧ nd ≤ n ∧ N < 16 ^ nd ∧ 16 ^ (nd - 1) ≤ N ∧
      4 * (nd - 1) + bitLength ((N / 16 ^ (nd - 1)) % 16) = bitLength N := by
  intro n
  induction n with
  | zero => intro h1 h2; simp at h2; omega
  | succ n ih =>
    intro hpos hlt
    unfold dropLeadingZeros
    by_cases htop : (N / 16 ^ n) % 16 = 0
    · have hlt' : N < 16 ^ n := by
        have hd_lt : N / 16 ^ n < 16 := by
          apply Nat.div_lt_of_lt_mul; simpa [Nat.pow_succ, Nat.mul_comm] using hlt
        have hd0 : N / 16 ^ n = 0 := by rw [Nat.mod_eq_of_lt hd_lt] at htop; exact htop
        exact (Nat.div_eq_zero_iff.1 hd0).resolve_left (by have := Nat.pow_pos (by omega : 0 < 16) (n := n); omega)
      have hb : ((N / 16 ^ n) % 16 == 0) = true := by simp [htop]
      simp only [hb, ↓reduceIte]
      obtain ⟨a, b, c, d, e⟩ := ih hpos hlt'
      exact ⟨a, by omega, c, d, e⟩
    · have hb : ((N / 16 ^ n) % 16 == 0) = false := by simp [htop]
      simp only [hb, Bool.false_eq_true, ↓reduceIte]
      have hd_lt : N / 16 ^ n < 16 := by
        apply Nat.div_lt_of_lt_mul; simpa [Nat.pow_succ, Nat.mul_comm] using hlt
      have hd_eq : (N / 16 ^ n) % 16 = N / 16 ^ n := Nat.mod_eq_of_lt hd_lt
      have hd_pos : 0 < N / 16 ^ n := by rw [hd_eq] at htop; omega
      have hlo : 16 ^ n ≤ N := by
        calc 16 ^ n = 1 * 16 ^ n := (Nat.one_mul _).symm
          _ ≤ (N / 16 ^ n) * 16 ^ n := Nat.mul_le_mul_right _ hd_pos
          _ ≤ N := Nat.div_mul_le_self N (16 ^ n)
      refine ⟨by omega, by omega, hlt, hlo, ?_⟩
      rw [show n + 1 - 1 = n by omega, hd_eq]
      have hd_ne : N / 16 ^ n ≠ 0 := by omega
      have hN_ne : N ≠ 0 := by omega
      unfold bitLength
      simp only [hd_ne, hN_ne, ↓reduceIte]
      have hpow2 : 16 ^ n = 2 ^ (4 * n) := by
        rw [Nat.pow_mul]
      have hlog_lo : 4 * n + Nat.log2 (N / 16 ^ n) ≤ Nat.log2 N := by
        have h1 : 2 ^ Nat.log2 (N / 16 ^ n) ≤ N / 16 ^ n := Nat.log2_self_le hd_ne
        have h2 : 2 ^ (4 * n + Nat.log2 (N / 16 ^ n)) ≤ N := by
          calc 2 ^ (4 * n + Nat.log2 (N / 16 ^ n)) = 2 ^ Nat.log2 (N / 16 ^ n) * 2 ^ (4 * n) := by
                rw [Nat.pow_add, Nat.mul_comm]
            _ = 2 ^ Nat.log2 (N / 16 ^ n) * 16 ^ n := by rw [hpow2]
            _ ≤ (N / 16 ^ n) * 16 ^ n := Nat.mul_le_mul_right _ h1
            _ ≤ N := Nat.div_mul_le_self N (16 ^ n)
        exact (Nat.le_log2 hN_ne).2 h2
      have hlog_hi : Nat.log2 N < 4 * n + Nat.log2 (N / 16 ^ n) + 1 := by
        have h1 : N / 16 ^ n < 2 ^ (Nat.log2 (N / 16 ^ n) + 1) := Nat.lt_log2_self
        have h2 : N < 2 ^ (4 * n + Nat.log2 (N / 16 ^ n) + 1) := by
          calc N < (N / 16 ^ n + 1) * 16 ^ n := by
                have hdm := Nat.div_add_mod N (16 ^ n)
                have hrm := Nat.mod_lt N (Nat.pow_pos (by omega : 0 < 16) : 0 < 16 ^ n)
                rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (16 ^ n)] at *
                omega
            _ ≤ 2 ^ (Nat.log2 (N / 16 ^ n) + 1) * 16 ^ n := Nat.mul_le_mul_right _ (by omega)
            _ = 2 ^ (Nat.log2 (N / 16 ^ n) + 1) * 2 ^ (4 * n) := by rw [hpow2]
            _ = 2 ^ (4 * n + Nat.log2 (N / 16 ^ n) + 1) := by rw [← Nat.pow_add]; congr 1; omega
        apply Classical.byContradiction; intro hc
        have ha : 2 ^ (4 * n + Nat.log2 (N / 16 ^ n) + 1) ≤ 2 ^ Nat.log2 N :=
          Nat.pow_le_pow_right (by omega : 1 ≤ 2) (by omega)
        have hb := Nat.log2_self_le hN_ne
        omega
      omega

theorem hexRoundTrip_proven : HexRoundTrip := by
  intro x hx
  by_cases hz : x.isZero = true
  · rw [eq_zero_of_isZero hz]
    cases x.sign <;> decide +kernel
  · have hz' : x.isZero = false := by cases hc : x.isZero <;> simp_all
    let xa := if x.sign then x.neg else x
    have hxa_fin : xa.isFinite = true := by cases hs : x.sign <;> simp [xa, hs, hx, neg_isFinite]
    have hxa_nz : xa.isZero = false := by cases hs : x.sign <;> simp [xa, hs, hz', neg_isZero]
    have hxa_s : xa.sign = false := by
      cases hs : x.sign
      · simp [xa, hs]
      · simp only [xa, hs, ↓reduceIte]; rw [(neg_fields x).1, hs]; rfl
    have hxa_abs : x.abs = xa := by
      unfold F64.abs; cases hs : x.sign <;> simp [xa, hs]
    have hlt_x : F64.lt x d0 = x.sign := by
      cases hs : x.sign
      · exact not_lt_d0_of_pos hx hs
      · exact lt_d0_of_neg hx hs hz'
    have heq_x0 : F64.eq x d0 = false := by
      rw [eq_of_finite hx d0_isFinite, d0_toRat]
      have : x.toRat ≠ 0 := by intro h0; have := (isZero_iff_toRat hx).2 h0; rw [hz'] at this; cases this
      simp [this]
    let N := xa.mant
    let E := xa.lsbExp
    have hN_pos : 0 < N := mant_pos_of_not_zero hxa_nz
    have hN_lt : N < 2 ^ 53 := mant_lt xa
    have hN_lt16 : N < 16 ^ 14 := by
      have h : 2 ^ 53 < 16 ^ 14 := by decide +kernel
      omega
    have hE_le : E ≤ 971 := lsbExp_le xa hxa_fin
    have hE_ge : -1074 ≤ E := by
      unfold E F64.lsbExp
      cases hb : xa.bexp with
      | zero => simp
      | succ k => simp; omega
    have hnorm : 2 ^ 52 ≤ N ∨ E = -1074 := by
      unfold N E F64.mant F64.lsbExp
      by_cases h0 : xa.bexp = 0
      · right; simp [h0]
      · left; simp [h0]
    have hxa_v : xa.toRat = (N : Rat) * pw E := by
      rw [toRat_of_finite hxa_fin, hxa_s]; simp [N, E]
    have hlog_le : Nat.log2 N + 1 ≤ 53 := by
      apply Classical.byContradiction; intro hc
      have h1 : 2 ^ 53 ≤ 2 ^ Nat.log2 N := Nat.pow_le_pow_right (by omega) (by omega)
      have h2 := Nat.log2_self_le (by omega : N ≠ 0)
      omega
    obtain ⟨he0, hm0_fin, hm0_s, hm0_v⟩ := frexp_of_dyadic hxa_fin hxa_s hN_pos hxa_v
    have hm0_nz : (F64.frexp xa).1.isZero = false := by
      cases hc : (F64.frexp xa).1.isZero
      · rfl
      · rw [toRat_of_isZero hc] at hm0_v
        have := Rat.mul_pos (natCast_pos' hN_pos) (pw_pos (-((Nat.log2 N + 1 : Nat) : Int))); grind
    let e0 := (F64.frexp xa).2
    let shift : Int := 1 - max (-1021 - e0) 0
    let m1 := F64.ldexp (F64.frexp xa).1 shift
    let e1 := e0 - shift
    have he1_eq : e1 = E + 52 := by
      rcases hnorm with hbig | hsub
      · have hlog52 : Nat.log2 N = 52 := by
          have h1 : 52 ≤ Nat.log2 N := (Nat.le_log2 (by omega)).2 hbig
          omega
        have he0_eq : e0 = E + 53 := by rw [show e0 = (F64.frexp xa).2 from rfl, he0, hlog52]; omega
        have hE_norm : -1074 ≤ E := hE_ge
        simp only [e1, shift, he0_eq]
        omega
      · by_cases hbig : 2 ^ 52 ≤ N
        · have hlog52 : Nat.log2 N = 52 := by
            have h1 : 52 ≤ Nat.log2 N := (Nat.le_log2 (by omega)).2 hbig
            omega
          have he0_eq : e0 = -1021 := by rw [show e0 = (F64.frexp xa).2 from rfl, he0, hsub, hlog52]; omega
          simp only [e1, shift, he0_eq, hsub]; omega
        · have hlog_lt : Nat.log2 N ≤ 51 := by
            apply Classical.byContradiction; intro hc
            have h1 : 2 ^ 52 ≤ 2 ^ Nat.log2 N := Nat.pow_le_pow_right (by omega) (by omega)
            have h2 := Nat.log2_self_le (by omega : N ≠ 0)
            omega
          have he0_le : e0 ≤ -1022 := by rw [show e0 = (F64.frexp xa).2 from rfl, he0, hsub]; omega
          simp only [e1, shift, hsub]; omega
    have hshift_bounds : -2200 ≤ shift ∧ shift ≤ 2200 := by
      have : -1074 ≤ e0 ∧ e0 ≤ 1024 := by
        rw [show e0 = (F64.frexp xa).2 from rfl, he0]; omega
      simp only [shift]; omega
    have hm1_eq : m1 = ofRat ((N : Rat) * pw (-52)) := by
      unfold m1 F64.ldexp
      simp only [hm0_fin, hm0_nz, Bool.not_true, Bool.false_eq_true, Bool.or_self, ↓reduceIte]
      simp only [show ¬ (2200 < shift) by omega, show ¬ (shift < -2200) by omega, ↓reduceIte]
      congr 1; rw [hm0_v, dyadic_eq, show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul,
        Rat.mul_assoc, ← pw_add]
      congr 2
      have : shift = e0 - (E + 52) := by omega
      rw [this, show e0 = (F64.frexp xa).2 from rfl, he0]; omega
    obtain ⟨hm1_fin, _, hm1_s, hm1_v⟩ := ofRat_dyadic_exact_pos hN_pos hN_lt (e := -52) (by omega) (by omega)
    rw [← hm1_eq] at hm1_fin hm1_s hm1_v
    have h16_13 : (16 ^ 13 : Nat) = 2 ^ 52 := by decide +kernel
    let k := N / 2 ^ 52
    let rem := N % 2 ^ 52
    have hN_eq : N = k * 2 ^ 52 + rem := by
      have := Nat.div_add_mod N (2 ^ 52); rw [Nat.mul_comm] at this; exact this.symm
    have hrem_lt : rem < 2 ^ 52 := Nat.mod_lt N (Nat.two_pow_pos 52)
    have hk_lt2 : k < 2 := by omega
    have hk_fl : m1.truncInt = (k : Int) := by
      unfold F64.truncInt F64.floorInt
      simp only [hm1_s, Bool.false_eq_true, ↓reduceIte, hm1_v]
      have hpw : pw (-52) = ((2 ^ 52 : Nat) : Rat)⁻¹ := by
        rw [show (-52 : Int) = -((52 : Nat) : Int) by omega, pw_neg, pw_natCast]
      have hpos := natCast_pos' (Nat.two_pow_pos 52)
      have hlo : (k : Rat) ≤ (N : Rat) * pw (-52) := by
        rw [hpw]
        have h1 : (k : Rat) * ((2 ^ 52 : Nat) : Rat) ≤ (N : Rat) := by
          exact_mod_cast (by rw [hN_eq]; omega : k * 2 ^ 52 ≤ N)
        have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (Rat.inv_pos.2 hpos))
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at h2
        exact h2
      have hhi : (N : Rat) * pw (-52) < ((k + 1 : Int) : Rat) := by
        rw [hpw]
        have h1 : (N : Rat) < ((k + 1 : Nat) : Rat) * ((2 ^ 52 : Nat) : Rat) := by
          exact_mod_cast (by rw [hN_eq, Nat.add_mul, Nat.one_mul]; omega : N < (k + 1) * 2 ^ 52)
        have h2 := (Rat.mul_lt_mul_right (Rat.inv_pos.2 hpos)).2 h1
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (by grind), Rat.mul_one] at h2
        exact_mod_cast h2
      exact rat_floor_eq_of_bounds (by exact_mod_cast hlo) hhi
    obtain ⟨hk_fin, hk_v⟩ := ofInt_exact_nat (m := k) (by omega)
    have hdiff : m1.toRat + -(F64.ofInt k).toRat = (rem : Rat) * pw (-52) := by
      rw [hm1_v, hk_v]
      have h1 : (k : Rat) = ((k * 2 ^ 52 : Nat) : Rat) * pw (-52) := by
        rw [Rat.natCast_mul, Rat.mul_assoc, ← pw_natCast, ← pw_add,
          show ((52 : Nat) : Int) + -52 = 0 by omega, pw_zero, Rat.mul_one]
      rw [h1, hN_eq, Rat.natCast_add]; grind
    have hfrac_spec : (F64.sub m1 (F64.ofInt k)).isFinite = true ∧
        (F64.sub m1 (F64.ofInt k)).sign = false ∧
        (F64.sub m1 (F64.ofInt k)).toRat = (rem : Rat) * pw (-52) := by
      change (F64.add m1 (F64.ofInt k).neg).isFinite = true ∧
        (F64.add m1 (F64.ofInt k).neg).sign = false ∧
        (F64.add m1 (F64.ofInt k).neg).toRat = (rem : Rat) * pw (-52)
      rw [add_of_finite hm1_fin (by rw [neg_isFinite]; exact hk_fin), toRat_neg, hdiff]
      by_cases hrem0 : rem = 0
      · rw [hrem0]
        simp only [show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, ↓reduceIte, hm1_s, Bool.false_and]
        exact ⟨zero_isFinite _, zero_sign false, zero_toRat _⟩
      · have hpos : 0 < (rem : Rat) * pw (-52) := Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
        rw [ite_eq_right (by grind : (rem : Rat) * pw (-52) ≠ 0)]
        obtain ⟨a, _, c, d⟩ := ofRat_dyadic_exact_pos (m := rem) (e := -52)
          (by omega) (by omega) (by omega) (by omega)
        exact ⟨a, c, d⟩
    let digits : List Char := hexDigits 13 (F64.sub m1 (F64.ofInt k))
    have hdigits_eq : digits = hexNibbleList 13 rem :=
      hexDigits_spec 13 rem _ (by omega) (by rw [h16_13]; exact hrem_lt)
        hfrac_spec.1 hfrac_spec.2.1 hfrac_spec.2.2
    let allNibbles : List Char := char_from_hex k :: digits
    have hall_eq : allNibbles = hexNibbleList 14 N := by
      simp only [allNibbles, hdigits_eq, hexNibbleList, h16_13]
      have hk16 : k % 16 = k := Nat.mod_eq_of_lt (by omega)
      rw [hk16]
    let esign : Char := if e1 < 0 then '-' else '+'
    let eabs : Nat := if e1 < 0 then (-e1).toNat else e1.toNat
    have heabs_le : eabs ≤ 1023 := by simp only [eabs]; split <;> omega
    let expBytes : List Nat := (intToDecimal eabs).toList.map Char.toNat
    obtain ⟨hexp_ne, hexp_dig, hexp_val⟩ := nat_toString_digits eabs
    let s := (float_hex x).toList.map Char.toNat
    let off : Nat := if x.sign then 1 else 0
    let s2 : Nat := off + 2
    let digBytes : List Nat := digits.map Char.toNat
    have hstr_eq : s =
        (if x.sign then [45] else []) ++ [48, 120] ++
        [(char_from_hex k).toNat, 46] ++ digBytes ++
        [112, esign.toNat] ++ expBytes := by
      show (float_hex x).toList.map Char.toNat = _
      unfold float_hex
      simp only [isNaN_false_of_finite hx, isInf_false_of_finite hx, heq_x0, hxa_abs, hlt_x,
        Bool.false_eq_true, ↓reduceIte]
      have hpair : (if e1 < 0 then ('-', (-e1).toNat) else ('+', e1.toNat)) = (esign, eabs) := by
        simp only [esign, eabs]; split <;> rfl
      rw [hpair, hk_fl]
      cases hs : x.sign <;>
        simp [String.toList_append, String.toList_ofList, List.append_assoc, digBytes, expBytes, digits] <;>
        rfl
    have hdig_len : digBytes.length = 13 := by
      simp [digBytes, hdigits_eq, hexNibbleList_length]
    have hdig_hex : ∀ i < 13, isHex (digBytes.getD i 0) = true := by
      intro i hi
      have hmem : digBytes.getD i 0 ∈ digBytes := by
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by omega)]
        exact List.getElem_mem _
      rcases List.mem_map.1 hmem with ⟨c, hc, hce⟩
      rw [← hce]
      rw [hdigits_eq] at hc
      exact hexNibbleList_all_hex 13 rem c hc
    have hhead_hex : isHex (char_from_hex k).toNat = true := isHex_char_from_hex (by omega)
    have hs_len : s.length = s2 + 15 + 2 + expBytes.length := by
      rw [hstr_eq]
      cases hs : x.sign <;> simp [s2, off, hs, hdig_len] <;> omega
    -- Byte accessors on s
    have hprefix_eq : s = ((if x.sign then [45] else []) ++ [48, 120]) ++
        ((char_from_hex k).toNat :: 46 :: digBytes) ++ ([112, esign.toNat] ++ expBytes) := by
      rw [hstr_eq]; simp [List.append_assoc]
    have hlen_p1 : ((if x.sign then [45] else []) ++ [48, 120]).length = s2 := by
      cases hs : x.sign <;> simp [s2, off, hs]
    have hlen_p2 : ((char_from_hex k).toNat :: 46 :: digBytes).length = 15 := by
      simp [hdig_len]
    have hlen_p12 : (((if x.sign then [45] else []) ++ [48, 120]) ++
        ((char_from_hex k).toNat :: 46 :: digBytes)).length = s2 + 15 := by
      rw [List.length_append, hlen_p1, hlen_p2]
    have hat_head : at_ s s2 = (char_from_hex k).toNat := by
      rw [hprefix_eq, List.append_assoc, at_append_right (by rw [hlen_p1]; omega), hlen_p1, Nat.sub_self]
      rfl
    have hat_dot : at_ s (s2 + 1) = 46 := by
      rw [hprefix_eq, List.append_assoc, at_append_right (by rw [hlen_p1]; omega), hlen_p1,
        show s2 + 1 - s2 = 1 by omega]
      rfl
    have hat_fdig : ∀ i < 13, at_ s (s2 + 2 + i) = digBytes.getD i 0 := by
      intro i hi
      rw [hprefix_eq, List.append_assoc, at_append_right (by rw [hlen_p1]; omega), hlen_p1,
        show s2 + 2 + i - s2 = i + 2 by omega,
        at_append_left (by rw [hlen_p2]; omega)]
      unfold at_; simp
    have hat_p : at_ s (s2 + 15) = 112 := by
      rw [hprefix_eq, at_append_right (by rw [hlen_p12]; omega), hlen_p12, Nat.sub_self]
      rfl
    have hat_esign : at_ s (s2 + 16) = esign.toNat := by
      rw [hprefix_eq, at_append_right (by rw [hlen_p12]; omega), hlen_p12,
        show s2 + 16 - (s2 + 15) = 1 by omega]
      rfl
    have hat_exp : ∀ i < expBytes.length, at_ s (s2 + 17 + i) = expBytes.getD i 0 := by
      intro i hi
      rw [hprefix_eq, at_append_right (by rw [hlen_p12]; omega), hlen_p12,
        show s2 + 17 + i - (s2 + 15) = i + 2 by omega]
      unfold at_; simp
    have h0_at_0 : at_ s 0 = (if x.sign then 45 else 48) := by
      rw [hprefix_eq]; cases hs : x.sign <;> simp <;> rfl
    have hat_off : at_ s off = 48 := by
      rw [hprefix_eq]; cases hs : x.sign <;> simp [off, hs] <;> rfl
    have hat_off1 : at_ s (off + 1) = 120 := by
      rw [hprefix_eq]; cases hs : x.sign <;> simp [off, hs] <;> rfl
    -- Scanning steps
    have hs0 : scanFrom s isSpace 0 = 0 := by
      unfold scanFrom
      apply scan_spec _ 0 0 (by omega) (by omega) (fun _ h1 h2 => by omega)
      rw [h0_at_0]; cases hs : x.sign <;> decide
    have hparse_inf : (_Py_parse_inf_or_nan s 0).2 = 0 := by
      unfold _Py_parse_inf_or_nan
      rw [h0_at_0]
      cases hs : x.sign
      · have h0 : at_ s 0 = 48 := by simpa [off, hs] using hat_off
        simp [case_insensitive_match, h0, toLower]
      · have h1 : at_ s 1 = 48 := by simpa [off, hs] using hat_off
        simp [case_insensitive_match, h1, toLower]
    have hs3 : scanFrom s isHex s2 = s2 + 1 := by
      unfold scanFrom
      apply scan_spec _ s2 (s2 + 1) (by omega) (by omega)
      · intro j h1 h2; rw [show j = s2 by omega, hat_head]; exact hhead_hex
      · rw [hat_dot]; decide
    have hs4 : scanFrom s isHex (s2 + 2) = s2 + 15 := by
      unfold scanFrom
      apply scan_spec _ (s2 + 2) (s2 + 15) (by omega) (by omega)
      · intro j h1 h2
        rw [show j = s2 + 2 + (j - (s2 + 2)) by omega, hat_fdig _ (by omega)]
        exact hdig_hex _ (by omega)
      · rw [hat_p]; decide
    have hexp0_dig : isDigit (at_ s (s2 + 17)) = true := by
      have hlen_pos : 0 < expBytes.length := by
        cases h : expBytes with
        | nil => exact (hexp_ne h).elim
        | cons _ _ => simp
      rw [show s2 + 17 = s2 + 17 + 0 by omega, hat_exp 0 hlen_pos]
      have hmem : expBytes.getD 0 0 ∈ expBytes := by
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlen_pos]
        exact List.getElem_mem _
      exact hexp_dig _ hmem
    have ht' : scanFrom s isDigit (s2 + 18) = s.length := by
      unfold scanFrom
      apply scan_spec _ (s2 + 18) s.length (by
        have : 0 < expBytes.length := by
          cases h : expBytes with | nil => exact (hexp_ne h).elim | cons _ _ => simp
        omega) (by omega)
      · intro j h1 h2
        have hidx : j - (s2 + 17) < expBytes.length := by omega
        rw [show j = s2 + 17 + (j - (s2 + 17)) by omega, hat_exp _ hidx]
        have hmem : expBytes.getD (j - (s2 + 17)) 0 ∈ expBytes := by
          rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hidx]
          exact List.getElem_mem _
        exact hexp_dig _ hmem
      · rw [at_len]; decide
    have hstrtol : strtolClip s (s2 + 16) s.length = e1 := by
      unfold strtolClip
      rw [hat_esign]
      have hsub_len : s.length - (s2 + 17) = expBytes.length := by omega
      have hfold : (List.range expBytes.length).foldl
          (fun acc i => 10 * acc + (at_ s (s2 + 17 + i) - 48)) 0 = eabs := by
        have hmap : (List.range expBytes.length).map (fun i => at_ s (s2 + 17 + i)) = expBytes := by
          apply List.ext_getElem
          · simp
          · intro i h1 h2
            simp only [List.getElem_map, List.getElem_range]
            rw [hat_exp i h2, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h2]
            rfl
        have h1 := congrArg (List.foldl (fun acc c => 10 * acc + (c - 48)) 0) hmap
        rw [List.foldl_map] at h1
        exact h1.trans hexp_val
      by_cases hneg : e1 < 0
      · have hes : esign = '-' := by simp [esign, hneg]
        simp only [hes, show ('-' : Char).toNat = 45 from rfl, beq_self_eq_true, Bool.true_or, ↓reduceIte,
          show s2 + 16 + 1 = s2 + 17 by omega, hsub_len, hfold]
        have : eabs = (-e1).toNat := by simp [eabs, hneg]
        rw [this]; simp only [longMin]; omega
      · have hes : esign = '+' := by simp [esign, hneg]
        simp only [hes, show ('+' : Char).toNat = 43 from rfl, show (43 == 45) = false by decide,
          beq_self_eq_true, Bool.false_or, Bool.false_eq_true, ↓reduceIte,
          show s2 + 16 + 1 = s2 + 17 by omega, hsub_len, hfold]
        have : eabs = e1.toNat := by simp [eabs, hneg]
        rw [this]; simp only [longMax]; omega
    -- hexDigit recovers nibbles of N
    let dig := hexDigit s (s2 + 14) 13
    have hdig_eq : ∀ j < 14, dig j = (N / 16 ^ j) % 16 := by
      intro j hj
      unfold dig hexDigit
      by_cases h13 : j < 13
      · simp only [h13, ↓reduceIte]
        have hidx : s2 + 14 - j = s2 + 2 + (12 - j) := by omega
        rw [hidx, hat_fdig (12 - j) (by omega)]
        have hget : digBytes.getD (12 - j) 0 = (allNibbles.getD (13 - j) '?').toNat := by
          have hlt : 12 - j < digits.length := by rw [hdigits_eq, hexNibbleList_length]; omega
          simp [allNibbles, digBytes, show 13 - j = (12 - j) + 1 by omega,
            List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_eq_getElem hlt]
        rw [hget, hall_eq, hexNibbleList_getD 14 N j hj,
          char_from_hex_lt16 (Nat.mod_lt _ (by omega))]; rfl
      · have hj13 : j = 13 := by omega
        subst hj13
        simp only [show ¬ (13 < 13) by omega, ↓reduceIte, show s2 + 14 - 1 - 13 = s2 by omega, hat_head]
        rw [char_from_hex_lt16 (by omega)]
        simp only [Option.getD_some, h16_13]
        exact (Nat.mod_eq_of_lt (by omega : k < 16)).symm
    -- hexValue takes the exact no-rounding path
    have hhexVal : hexValue dig 14 13 e1 = .ok xa := by
      let nd := dropLeadingZeros (fun j => (N / 16 ^ j) % 16) 14
      have hdrop_eq : dropLeadingZeros dig 14 = nd := by
        have hcongr : ∀ m ≤ 14, dropLeadingZeros dig m =
            dropLeadingZeros (fun j => (N / 16 ^ j) % 16) m := by
          intro m
          induction m with
          | zero => intro _; rfl
          | succ m ihm =>
            intro hm; unfold dropLeadingZeros
            rw [hdig_eq m (by omega), ihm (by omega)]
        exact hcongr 14 (by omega)
      obtain ⟨hnd_pos, hnd_le, hN_lt_nd, hlo_nd, hbit_nd⟩ := dropLeadingZeros_spec N 14 hN_pos hN_lt16
      have hbit_eq : bitsOfDigit (dig (nd - 1)) = bitLength ((N / 16 ^ (nd - 1)) % 16) := by
        unfold bitsOfDigit; rw [hdig_eq (nd - 1) (by omega)]
      have htop_eq : (e1 - 4 * ((13 : Nat) : Int)) + 4 * ((nd : Int) - 1) +
          (bitsOfDigit (dig (nd - 1)) : Int) = E + (bitLength N : Int) := by
        rw [hbit_eq, he1_eq]
        have hcast : 4 * ((nd : Int) - 1) + (bitLength ((N / 16 ^ (nd - 1)) % 16) : Int) =
            (bitLength N : Int) := by
          have : 4 * (nd - 1) + bitLength ((N / 16 ^ (nd - 1)) % 16) = bitLength N := hbit_nd
          have hsub : ((nd - 1 : Nat) : Int) = (nd : Int) - 1 := by omega
          rw [← hsub]; exact_mod_cast this
        omega
      have hbl_bounds : 1 ≤ bitLength N ∧ bitLength N ≤ 53 := by
        unfold bitLength; simp only [show N ≠ 0 by omega, ↓reduceIte]
        exact ⟨by omega, hlog_le⟩
      have htop_bounds : -1073 ≤ E + (bitLength N : Int) ∧ E + (bitLength N : Int) ≤ 1024 := by
        omega
      have hlsb_le : max (E + (bitLength N : Int)) (-1021) - 53 ≤ E := by
        rcases hnorm with hbig | hsub
        · have hbl53 : bitLength N = 53 := by
            unfold bitLength; simp only [show N ≠ 0 by omega, ↓reduceIte]
            have : 52 ≤ Nat.log2 N := (Nat.le_log2 (by omega)).2 hbig
            omega
          omega
        · omega
      have haccum : hexAccum dig nd (nd - 1) d0 = F64.ofInt N := by
        have hval_eq : hexValAux (fun j => (N / 16 ^ j) % 16) nd (nd - 1) 0 = N := by
          rw [hexValAux_nibbles, Nat.zero_mul, Nat.zero_add, Nat.mod_eq_of_lt hN_lt_nd]
        have hcongr_acc : ∀ m i : Nat, ∀ acc : F64, i < 14 → m ≤ i + 1 →
            hexAccum dig m i acc = hexAccum (fun j => (N / 16 ^ j) % 16) m i acc := by
          intro m
          induction m with
          | zero => intro _ _ _ _; rfl
          | succ m ihm =>
            intro i acc hi hm; unfold hexAccum
            rw [hdig_eq i hi, ihm (i - 1) _ (by omega) (by omega)]
        rw [hcongr_acc nd (nd - 1) d0 (by omega) (by omega)]
        have hd0_eq : d0 = F64.ofInt (0 : Nat) := by decide +kernel
        rw [hd0_eq, hexAccum_eq_ofInt _ nd (nd - 1) 0 (by rw [hval_eq]; exact hN_lt)
          (fun j _ => Nat.mod_lt _ (by omega)), hval_eq]
      have hldexp : F64.ldexp (F64.ofInt N) E = xa := by
        obtain ⟨hif_fin, hif_v⟩ := ofInt_exact_nat hN_lt
        have hif_nz : (F64.ofInt N).isZero = false := by
          cases hc : (F64.ofInt N).isZero
          · rfl
          · rw [toRat_of_isZero hc] at hif_v; have := natCast_pos' hN_pos; grind
        unfold F64.ldexp
        simp only [hif_fin, hif_nz, Bool.not_true, Bool.false_eq_true, Bool.or_self, ↓reduceIte]
        simp only [show ¬ (2200 < E) by omega, show ¬ (E < -2200) by omega, ↓reduceIte]
        rw [hif_v, dyadic_eq, show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul,
          ← hxa_v, ofRat_toRat hxa_fin hxa_nz]
      unfold hexValue
      have hnd_ne : (nd == 0) = false := by simp only [beq_eq_false_iff_ne]; omega
      have hlo_e1 : decide (e1 < longMinDiv2) = false := by
        exact decide_eq_false (by simp only [longMinDiv2]; omega)
      have hhi_e1 : ¬ (longMaxDiv2 < e1) := by simp only [longMaxDiv2]; omega
      have hE_eq : e1 - 4 * ((13 : Nat) : Int) = E := by omega
      simp only [hdrop_eq, hnd_ne, hlo_e1, hhi_e1, Bool.or_self, Bool.false_eq_true, ↓reduceIte, hE_eq]
      rw [hE_eq] at htop_eq
      rw [htop_eq]
      simp only [show ¬ (E + (bitLength N : Int) < -1074) by omega,
        show ¬ (1024 < E + (bitLength N : Int)) by omega,
        hlsb_le, ↓reduceIte, haccum, hldexp]
    have hfin : hexFinish s s.length xa x.sign = .ok x := by
      unfold hexFinish
      have hsc : scanFrom s isSpace s.length = s.length := by
        unfold scanFrom
        apply scan_spec _ s.length s.length (by omega) (by omega) (fun _ h1 h2 => by omega)
        rw [at_len]; decide
      rw [hsc]; simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      congr 1; cases hs : x.sign <;> simp [xa, hs, neg_neg]
    -- Put everything together in float_fromhex
    change float_fromhex s = .ok x
    unfold float_fromhex
    simp only [hs0, hparse_inf, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, h0_at_0]
    have hs1_eq : (if (if x.sign then 45 else 48) == 45 then (true, 1) else if (if x.sign then 45 else 48) == 43 then (false, 1) else (false, 0)) =
        (x.sign, off) := by cases hs : x.sign <;> simp [off, hs]
    have hskip0x : (if at_ s off == 48 && (at_ s (off + 1) == 120 || at_ s (off + 1) == 88) then off + 2 else off) = s2 := by
      rw [hat_off, hat_off1]; rfl
    have hsign_off : (if esign.toNat == 45 || esign.toNat == 43 then s2 + 16 + 1 else s2 + 16) = s2 + 17 := by
      by_cases hneg : e1 < 0
      · simp [esign, hneg]
      · simp [esign, hneg]
    simp only [hs1_eq, hskip0x, hs3, hat_dot, beq_self_eq_true, ↓reduceIte, hs4,
      show s2 + 15 - 1 = s2 + 14 by omega,
      show s2 + 14 - s2 = 14 by omega,
      show s2 + 14 - (s2 + 1) = 13 by omega,
      show (14 == 0) = false by decide,
      show ¬ ((2 ^ 62 - 1074) / 4 < 14) by decide,
      hat_p, beq_self_eq_true, Bool.true_or, hat_esign,
      show s2 + 15 + 1 = s2 + 16 by omega,
      hsign_off,
      hexp0_dig, Bool.not_true, Bool.false_eq_true,
      show s2 + 17 + 1 = s2 + 18 by omega, ht', hstrtol]
    change (match hexValue dig 14 13 e1 with
      | Except.error e => Except.error e
      | Except.ok v => hexFinish s s.length v x.sign) = Except.ok x
    rw [hhexVal]
    exact hfin

end PyLean.Binary64
