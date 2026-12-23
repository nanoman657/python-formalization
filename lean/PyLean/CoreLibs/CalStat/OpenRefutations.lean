import PyLean.CoreLibs.CalStat.StatBugs
import PyLean.CoreLibs.CalStat.Stat

/-!
Kernel-verified refutation of `calstat-statistics-decimal-sqrt-nearest` (`DecimalSqrtNearest`).
Pure Lean 4 stdlib (no Mathlib tactics). Proves `2 ^ 13301 < 10 ^ 4004` via a 17-step `CertLo`
squaring chain, then shows `decExp (2^L)` overshoots by `>= 28`, forcing `decRound (2^L) = 0`
and `decimalSqrtOfFrac (2^L) 1 = .ok (pow10 (-1000026))`, violating the midpoint bound at `y = 1`.
-/

namespace PyLean.CoreLibs.CalStat.OpenRefutations

open PyLean PyLean.CoreLibs.CalStat

private def CertLo (a s m : Nat) : Prop := m * 2 ^ s ≤ 10 ^ a

private theorem certLo_base : CertLo 1 0 10 := by simp [CertLo]

private theorem certLo_mul {a1 s1 m1 a2 s2 m2 a s m : Nat} (sh : Nat)
    (h1 : CertLo a1 s1 m1) (h2 : CertLo a2 s2 m2)
    (ha : a1 + a2 = a) (hs : s1 + s2 + sh = s) (hm : (m1 * m2) >>> sh = m) :
    CertLo a s m := by
  unfold CertLo at h1 h2 ⊢
  subst ha; subst hs; subst hm
  have hsh : ((m1 * m2) >>> sh) * 2 ^ sh ≤ m1 * m2 := by
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_mul_le_self (m1 * m2) (2 ^ sh)
  calc ((m1 * m2) >>> sh) * 2 ^ (s1 + s2 + sh)
      = (((m1 * m2) >>> sh) * 2 ^ sh) * (2 ^ s1 * 2 ^ s2) := by
          rw [Nat.pow_add, Nat.pow_add]; ac_rfl
    _ ≤ (m1 * m2) * (2 ^ s1 * 2 ^ s2) := Nat.mul_le_mul_right _ hsh
    _ = (m1 * 2 ^ s1) * (m2 * 2 ^ s2) := by ac_rfl
    _ ≤ 10 ^ a1 * 10 ^ a2 := Nat.mul_le_mul h1 h2
    _ = 10 ^ (a1 + a2) := (Nat.pow_add 10 a1 a2).symm

private theorem pow2_13301_lt_pow10_4004 : 2 ^ 13301 < 10 ^ 4004 := by
  have u0 := certLo_base
  have u1 : CertLo 2 0 100 := certLo_mul 0 u0 u0 rfl rfl (by decide)
  have u2 : CertLo 3 0 1000 := certLo_mul 0 u1 u0 rfl rfl (by decide)
  have u3 : CertLo 6 0 1000000 := certLo_mul 0 u2 u2 rfl rfl (by decide)
  have u4 : CertLo 7 0 10000000 := certLo_mul 0 u3 u0 rfl rfl (by decide)
  have u5 : CertLo 14 0 100000000000000 := certLo_mul 0 u4 u4 rfl rfl (by decide)
  have u6 : CertLo 15 0 1000000000000000 := certLo_mul 0 u5 u0 rfl rfl (by decide)
  have u7 : CertLo 30 0 1000000000000000000000000000000 := certLo_mul 0 u6 u6 rfl rfl (by decide)
  have u8 : CertLo 31 0 10000000000000000000000000000000 := certLo_mul 0 u7 u0 rfl rfl (by decide)
  have u9 : CertLo 62 78 330872245021211069948563476827985141426 := certLo_mul 78 u8 u8 rfl rfl (by decide)
  have u10 : CertLo 124 284 321722349341751807383684510841980560537 := certLo_mul 128 u9 u9 rfl rfl (by decide)
  have u11 : CertLo 125 288 201076468338594879614802819276237850335 := certLo_mul 4 u10 u0 rfl rfl (by decide)
  have u12 : CertLo 250 703 237636445786894977939384050729387888655 := certLo_mul 127 u11 u11 rfl rfl (by decide)
  have u13 : CertLo 500 1533 331907179776661314462300125441430898505 := certLo_mul 127 u12 u12 rfl rfl (by decide)
  have u14 : CertLo 1000 3194 323738126615571024202221728199146780351 := certLo_mul 128 u13 u13 rfl rfl (by decide)
  have u15 : CertLo 1001 3198 202336329134731890126388580124466737719 := certLo_mul 4 u14 u0 rfl rfl (by decide)
  have u16 : CertLo 2002 6523 240623635354168029999784828670504943151 := certLo_mul 127 u15 u15 rfl rfl (by decide)
  have u17 : CertLo 4004 13174 170152025257624069735579319257071412338 := certLo_mul 128 u16 u16 rfl rfl (by decide)
  have hlt : 2 ^ 127 < 170152025257624069735579319257071412338 := by decide
  calc 2 ^ 13301 = 2 ^ 127 * 2 ^ 13174 := by rw [← Nat.pow_add]
    _ < 170152025257624069735579319257071412338 * 2 ^ 13174 :=
        Nat.mul_lt_mul_of_pos_right hlt (Nat.pow_pos (by decide))
    _ ≤ 10 ^ 4004 := u17

private theorem decExp_go_ge (q : Rat) : ∀ (f : Nat) (e : Int), e - (f : Int) ≤ decExp.go q f e
  | 0, e => by simp [decExp.go]
  | f + 1, e => by
      simp only [decExp.go]
      split
      · have := decExp_go_ge q f (e + 1); omega
      · split
        · have := decExp_go_ge q f (e - 1); omega
        · omega

private theorem decExp_ge_sub8 (q : Rat) :
    ((Flt.floorLog2 q.num.natAbs q.den) * 30103) / 100000 - 8 ≤ decExp q := by
  unfold decExp
  exact decExp_go_ge q 8 _

private theorem floorLog2_pow2_one (L : Nat) : Flt.floorLog2 (2 ^ L) 1 = (L : Int) := by
  unfold Flt.floorLog2
  have hpos : 2 ^ L ≠ 0 := Nat.ne_of_gt (Nat.pow_pos (by decide))
  have hlog : (2 ^ L).log2 = L := by rw [Nat.log2_two_pow]
  have hge : 1 * 2 ^ L ≤ 2 ^ L := by simp
  simp [hlog]

private theorem rat_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by
  have h1' := (Rat.lt_iff a b).mp h1
  have h2' := (Rat.lt_iff b c).mp h2
  refine (Rat.lt_iff a c).mpr ?_
  have hda : (0 : Int) < a.den := Int.natCast_pos.mpr a.den_pos
  have hdb : (0 : Int) < b.den := Int.natCast_pos.mpr b.den_pos
  have hdc : (0 : Int) < c.den := Int.natCast_pos.mpr c.den_pos
  have hm1 : a.num * b.den * c.den < b.num * a.den * c.den :=
    Int.mul_lt_mul_of_pos_right h1' hdc
  have hm2 : b.num * c.den * a.den < c.num * b.den * a.den :=
    Int.mul_lt_mul_of_pos_right h2' hda
  have htr : a.num * c.den * b.den < c.num * a.den * b.den := by
    have ha1 : a.num * c.den * b.den = a.num * b.den * c.den := by ac_rfl
    have ha2 : b.num * a.den * c.den = b.num * c.den * a.den := by ac_rfl
    have ha3 : c.num * a.den * b.den = c.num * b.den * a.den := by ac_rfl
    omega
  exact Int.lt_of_mul_lt_mul_right htr (Int.le_of_lt hdb)

private theorem rat_le_of_lt {a b : Rat} (h : a < b) : a ≤ b :=
  (Rat.le_iff a b).mpr (Int.le_of_lt ((Rat.lt_iff a b).mp h))

private theorem rat_num_zero : (0 : Rat).num = 0 := rfl
private theorem rat_den_zero : (0 : Rat).den = 1 := rfl
private theorem rat_num_one : (1 : Rat).num = 1 := rfl
private theorem rat_den_one : (1 : Rat).den = 1 := rfl

private theorem rat_div_nat_eq_mkRat (n d : Nat) (hd : 0 < d) :
    (n : Rat) / (d : Rat) = mkRat n d := by
  have h1 : mkRat n d = Rat.divInt n d := by
    simp [mkRat, Rat.divInt, Nat.ne_of_gt hd]
  rw [h1]
  have hd_eq : ((d : Nat) : Rat) = ((d : Int) : Rat) := rfl
  have hn_eq : ((n : Nat) : Rat) = ((n : Int) : Rat) := rfl
  rw [hd_eq, hn_eq]
  exact (Rat.divInt_eq_div n d).symm

private theorem rat_mkRat_eq_div (n d : Nat) (hd : 0 < d) :
    mkRat n d = (n : Rat) / (d : Rat) :=
  (rat_div_nat_eq_mkRat n d hd).symm

private theorem rat_div_nat_nonneg (n d : Nat) (hd : 0 < d) :
    (0 : Rat) ≤ (n : Rat) / (d : Rat) := by
  rw [rat_div_nat_eq_mkRat n d hd, Rat.le_iff]
  have hd_ne : d ≠ 0 := Nat.ne_of_gt hd
  have hnn : (0 : Int) ≤ (mkRat n d).num := by
    rw [Rat.num_mkRat, ite_eq_right hd_ne]
    exact Int.ediv_nonneg (Int.natCast_nonneg n) (Int.natCast_nonneg _)
  have : ((0 : Rat).num * ((mkRat n d).den : Int)) = 0 := by simp [rat_num_zero]
  have : (mkRat n d).num * ((0 : Rat).den : Int) = (mkRat n d).num := by simp [rat_den_zero]
  omega

private theorem rat_mul_div_cancel (a b : Rat) (hb : b ≠ 0) : (a / b) * b = a := by
  rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel b hb, Rat.mul_one]

private theorem rat_lt_of_mul_lt_right {a b c : Rat} (hc : 0 < c) (h : a * c < b * c) : a < b := by
  by_cases hlt : a < b
  · exact hlt
  · have hle : b ≤ a := Rat.not_lt.mp hlt
    have hmul : b * c ≤ a * c := by
      by_cases heq : b = a
      · subst heq; exact Rat.le_refl
      · have hle_i := (Rat.le_iff b a).mp hle
        have hne : b.num * a.den ≠ a.num * b.den := fun hh => heq (Rat.eq_iff_mul_eq_mul.mpr hh)
        have hba : b < a := (Rat.lt_iff b a).mpr (by omega)
        exact rat_le_of_lt (Rat.mul_lt_mul_of_pos_right hba hc)
    have h1 := (Rat.lt_iff (a * c) (b * c)).mp h
    have h2 := (Rat.le_iff (b * c) (a * c)).mp hmul
    omega

private theorem rat_div_nat_lt_one {n d : Nat} (hd : 0 < d) (hlt : n < d) :
    (n : Rat) / (d : Rat) < 1 := by
  have hd_pos : (0 : Rat) < (d : Rat) := by exact_mod_cast hd
  have hd_ne : (d : Rat) ≠ 0 := fun h0 => Rat.lt_irrefl (h0 ▸ hd_pos)
  have h1 : ((n : Rat) / (d : Rat)) * (d : Rat) < 1 * (d : Rat) := by
    rw [rat_mul_div_cancel _ _ hd_ne, Rat.one_mul]
    exact_mod_cast hlt
  exact rat_lt_of_mul_lt_right hd_pos h1

private theorem rat_div_nat_lt_half {n d : Nat} (hd : 0 < d) (hlt : 2 * n < d) :
    (n : Rat) / (d : Rat) < mkRat 1 2 := by
  have hd_pos : (0 : Rat) < (d : Rat) := by exact_mod_cast hd
  have h2_pos : (0 : Rat) < 2 := by decide
  have hhd_pos : (0 : Rat) < (d : Rat) * 2 := Rat.mul_pos hd_pos h2_pos
  have hd_ne : (d : Rat) ≠ 0 := fun h0 => Rat.lt_irrefl (h0 ▸ hd_pos)
  have hhalf_eq : mkRat 1 2 = (1 : Rat) / (2 : Rat) := by
    simpa using (rat_mkRat_eq_div 1 2 (by decide))
  have hlt_r : (2 * n : Rat) < (d : Rat) := by exact_mod_cast hlt
  have h1 : ((n : Rat) / (d : Rat)) * ((d : Rat) * 2) < (mkRat 1 2) * ((d : Rat) * 2) := by
    have lhs : ((n : Rat) / (d : Rat)) * ((d : Rat) * 2) = (2 * n : Rat) := by
      rw [← Rat.mul_assoc, rat_mul_div_cancel _ _ hd_ne, Rat.mul_comm]
    have rhs : (mkRat 1 2) * ((d : Rat) * 2) = (d : Rat) := by
      rw [hhalf_eq, Rat.mul_comm (d : Rat) 2, ← Rat.mul_assoc, rat_mul_div_cancel _ _ (by decide), Rat.one_mul]
    rw [lhs, rhs]
    exact hlt_r
  exact rat_lt_of_mul_lt_right hhd_pos h1

private theorem decRound_eq_zero_of_lt_half_pow (n E : Nat)
    (hn_pos : 0 < n) (hn_lt : n < 10 ^ E)
    (he : (E : Int) + 28 ≤ decExp (n : Rat)) :
    decRound (n : Rat) = 0 := by
  have hne : (n : Rat) ≠ 0 := by
    intro h0
    have : n = 0 := by exact_mod_cast h0
    omega
  have hnonneg : ¬ ((n : Rat) < 0) := by
    intro hl
    have h0lt : (0 : Rat) < (n : Rat) := by exact_mod_cast hn_pos
    exact Rat.lt_irrefl (rat_lt_trans h0lt hl)
  simp only [decRound, hne, hnonneg, ↓reduceIte, decRoundAbs]
  let ex : Int := decExp (n : Rat) - 27
  have hex_ge : (E : Int) + 1 ≤ ex := by omega
  have hex_pos : 0 ≤ ex := by omega
  have hex_nat : E + 1 ≤ ex.toNat := by omega
  have h2n_lt : 2 * n < 10 ^ ex.toNat := by
    have h1 : 10 * 10 ^ E ≤ 10 ^ ex.toNat := by
      have := Nat.pow_le_pow_right (by decide : 0 < 10) hex_nat
      simpa [Nat.pow_succ, Nat.mul_comm] using this
    omega
  have hpow_eq : pow10 ex = ((10 ^ ex.toNat : Nat) : Rat) := by
    simp [pow10, hex_pos]
  have hpow_pos_nat : 0 < 10 ^ ex.toNat := Nat.pow_pos (by decide)
  have hsc_lt_half : (n : Rat) / pow10 ex < mkRat 1 2 := by
    rw [hpow_eq]; exact rat_div_nat_lt_half hpow_pos_nat h2n_lt
  have hsc_lt1 : (n : Rat) / pow10 ex < (1 : Rat) := by
    rw [hpow_eq]; exact rat_div_nat_lt_one hpow_pos_nat (by omega)
  have hsc_nonneg : (0 : Rat) ≤ (n : Rat) / pow10 ex := by
    rw [hpow_eq]; exact rat_div_nat_nonneg n (10 ^ ex.toNat) hpow_pos_nat
  have hm0 : natFloor ((n : Rat) / pow10 ex) = 0 := by
    unfold natFloor
    have hnum_lt : ((n : Rat) / pow10 ex).num < (((n : Rat) / pow10 ex).den : Int) := by
      have := (Rat.lt_iff ((n : Rat) / pow10 ex) 1).mp hsc_lt1
      simpa [rat_num_one, rat_den_one] using this
    have hnum_nn : 0 ≤ ((n : Rat) / pow10 ex).num := Rat.num_nonneg.mpr hsc_nonneg
    exact Nat.div_eq_of_lt (by omega)
  change (let m := natFloor ((n : Rat) / pow10 ex)
          let frac := (n : Rat) / pow10 ex - (m : Rat)
          let m' := if frac > mkRat 1 2 ∨ (frac = mkRat 1 2 ∧ m % 2 = 1) then m + 1 else m
          (m' : Rat) * pow10 ex) = 0
  have hnot_gt : ¬ ((n : Rat) / pow10 ex > mkRat 1 2) :=
    fun hgt => Rat.lt_irrefl (rat_lt_trans hsc_lt_half hgt)
  have hcast0 : ((0 : Nat) : Rat) = 0 := rfl
  have hsub0 : (n : Rat) / pow10 ex - (0 : Rat) = (n : Rat) / pow10 ex := by
    rw [Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
  simp only [hm0, hcast0, hsub0, Nat.zero_mod,
    show ¬ ((0 : Nat) = 1) by decide, and_false, or_false, hnot_gt, ↓reduceIte, Rat.zero_mul]

private theorem pow10_neg_pos (k : Nat) : (0 : Rat) < mkRat 1 (10 ^ k) := by
  have hd : 0 < 10 ^ k := Nat.pow_pos (by decide)
  have h1 : mkRat 1 (10 ^ k) = (1 : Rat) / ((10 ^ k : Nat) : Rat) := by
    simpa using rat_mkRat_eq_div 1 (10 ^ k) hd
  rw [h1]
  have hd_pos : (0 : Rat) < ((10 ^ k : Nat) : Rat) := by exact_mod_cast hd
  have hm : (0 : Rat) * ((10 ^ k : Nat) : Rat) < ((1 : Rat) / ((10 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat) := by
    rw [Rat.zero_mul, rat_mul_div_cancel _ _ (by intro h0; exact Rat.lt_irrefl (h0 ▸ hd_pos))]
    decide
  exact rat_lt_of_mul_lt_right hd_pos hm

private theorem pow10_neg_lt_one (k : Nat) (hk : 0 < k) : mkRat 1 (10 ^ k) < 1 := by
  have hd : 0 < 10 ^ k := Nat.pow_pos (by decide)
  have h1lt : 1 < 10 ^ k := Nat.one_lt_pow (Nat.ne_of_gt hk) (by decide)
  have h1 : mkRat 1 (10 ^ k) = (1 : Rat) / ((10 ^ k : Nat) : Rat) := by
    simpa using rat_mkRat_eq_div 1 (10 ^ k) hd
  rw [h1]
  exact rat_div_nat_lt_one hd h1lt

private theorem pow10_neg_num (k : Nat) : (mkRat 1 (10 ^ k)).num = 1 := by
  have hd : 10 ^ k ≠ 0 := Nat.ne_of_gt (Nat.pow_pos (by decide))
  rw [Rat.num_mkRat, ite_eq_right hd]
  have hg : Int.gcd 1 ((10 ^ k : Nat) : Int) = 1 := by simp [Int.gcd]
  simp [hg]

private theorem decimalSqrtNearest_of_witness (n : Int) (M E L : Nat)
    (hM : M = 3000000) (hE : E = 4004 * M) (hL : L = 13301 * M)
    (hn_eq : n = ((2 ^ L : Nat) : Int))
    (h : DecimalSqrtNearest) : False := by
  have hbound : 2 ^ L < 10 ^ E := by
    rw [hL, hE, Nat.pow_mul, Nat.pow_mul]
    exact Nat.pow_lt_pow_left pow2_13301_lt_pow10_4004 (by omega)
  have hL_pos : 0 < 2 ^ L := Nat.pow_pos (by decide)
  have hn_pos : 0 < n := by rw [hn_eq]; exact Int.natCast_pos.mpr hL_pos
  have hn_ge_4_int : 4 ≤ n := by
    rw [hn_eq]
    have h4 : 4 ≤ 2 ^ L := by
      calc 4 = 2 ^ 2 := by decide
        _ ≤ 2 ^ L := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have hfl : Flt.floorLog2 ((n : Rat)).num.natAbs ((n : Rat)).den = (L : Int) := by
    have hnum : ((n : Rat)).num.natAbs = 2 ^ L := by rw [hn_eq]; simp
    have hden : ((n : Rat)).den = 1 := by rw [hn_eq]; simp
    rw [hnum, hden]
    exact floorLog2_pow2_one L
  have he : (E : Int) + 28 ≤ decExp (n : Rat) := by
    have hsub := decExp_ge_sub8 (n : Rat)
    rw [hfl] at hsub
    have harith : ((L : Int) * 30103) / 100000 - 8 ≥ (E : Int) + 28 := by omega
    omega
  have hround0 : decRound (n : Rat) = 0 := by
    have hcast : (n : Rat) = ((2 ^ L : Nat) : Rat) := by rw [hn_eq]; simp
    rw [hcast] at he ⊢
    exact decRound_eq_zero_of_lt_half_pow (2 ^ L) E hL_pos hbound he
  have hp_eq : pow10 (-1000026) = mkRat 1 (10 ^ 1000026) := by simp [pow10]
  have hsqrt_ok : decimalSqrtOfFrac n 1 = .ok (pow10 (-1000026)) := by
    have hn_ne0 : n ≠ 0 := Int.ne_of_gt hn_pos
    have hn_nle : ¬ (n ≤ 0) := by omega
    have hdiv : Dec.div (.fin (n : Rat)) (.fin (1 : Rat)) = .ok (.fin 0) := by
      have hd1 : (n : Rat) / (1 : Rat) = (n : Rat) := by
        rw [Rat.div_def, show (1 : Rat)⁻¹ = 1 by rw [← Rat.one_mul (1 : Rat)⁻¹, Rat.mul_inv_cancel 1 (by decide)], Rat.mul_one]
      simp [Dec.div, hd1, hround0]
    have hnp : decNextPlus 0 = pow10 (-1000026) := by simp [decNextPlus]
    have hsq0 : decSqrtFin 0 = 0 := by simp [decSqrtFin]
    unfold decimalSqrtOfFrac
    simp only [hn_ne0, hn_nle, ↓reduceIte, show ((1 : Int) : Rat) = 1 from rfl]
    rw [hdiv]
    simp only [show ¬ ((0 : Rat) < 0) by decide, ↓reduceIte, hsq0, hnp]
    have hp_num : (pow10 (-1000026)).num = 1 := by rw [hp_eq]; exact pow10_neg_num 1000026
    have hp_den_ge1 : (1 : Int) ≤ (pow10 (-1000026)).den := by
      have := (pow10 (-1000026)).den_pos; omega
    have hden_sq_ge1 : (1 : Int) ≤ ((pow10 (-1000026)).den : Int) ^ 2 := by
      have hh := Int.mul_le_mul hp_den_ge1 hp_den_ge1 (by decide) (by omega)
      simpa [Int.pow_succ, Int.pow_zero] using hh
    have hgt' :
        4 * n * (((0 : Rat).den : Int) * ((pow10 (-1000026)).den : Int)) ^ 2 >
          1 * (((0 : Rat).den : Int) * (pow10 (-1000026)).num + ((pow10 (-1000026)).den : Int) * (0 : Rat).num) ^ 2 := by
      rw [rat_den_zero, rat_num_zero, hp_num]
      have h1 : ((1 : Nat) : Int) = 1 := rfl
      rw [h1, Int.mul_zero, Int.add_zero, Int.mul_one, Int.one_mul]
      have h1_sq : (1 : Int) * (1 : Int) ^ 2 = 1 := by decide
      rw [h1_sq]
      have : 16 * 1 ≤ 4 * n * ((pow10 (-1000026)).den : Int) ^ 2 := by
        have h4n : 16 ≤ 4 * n := by omega
        exact Int.mul_le_mul h4n hden_sq_ge1 (by decide) (by omega)
      omega
    split
    · rfl
    · exact absurd hgt' (by assumption)
  have hp10_pos : (0 : Rat) < pow10 (-1000026) := by rw [hp_eq]; exact pow10_neg_pos 1000026
  have hr_lt_1 : pow10 (-1000026) < (1 : Rat) := by
    rw [hp_eq]; exact pow10_neg_lt_one 1000026 (by decide)
  have hmid := (h n 1 (pow10 (-1000026)) 1
    hn_pos (by decide) (by decide) (by decide +kernel) hsqrt_ok).1 hr_lt_1
  have hmid_lt1 : ((pow10 (-1000026) + 1) / 2) * ((pow10 (-1000026) + 1) / 2) * 1 < 1 := by
    have h1_lt : pow10 (-1000026) + 1 < 2 := by
      have hadd : pow10 (-1000026) + 1 < 1 + 1 :=
        (Rat.add_lt_add_right (c := (1 : Rat))).mpr hr_lt_1
      have h11 : (1 : Rat) + 1 = 2 := by
        change ((1 : Int) : Rat) + ((1 : Int) : Rat) = ((2 : Int) : Rat)
        rw [← Rat.intCast_add]
        rfl
      rwa [h11] at hadd
    have h0_lt : (0 : Rat) < pow10 (-1000026) + 1 :=
      rat_lt_trans (by decide : (0 : Rat) < 1) (by
        have hadd : 0 + (1 : Rat) < pow10 (-1000026) + 1 :=
          (Rat.add_lt_add_right (c := (1 : Rat))).mpr hp10_pos
        rwa [Rat.zero_add] at hadd)
    have h2pos : (0 : Rat) < 2 := by decide
    have hhalf_lt1 : (pow10 (-1000026) + 1) / 2 < 1 := by
      apply rat_lt_of_mul_lt_right h2pos
      rw [rat_mul_div_cancel _ _ (by decide), Rat.one_mul]
      exact h1_lt
    have hhalf_pos : (0 : Rat) < (pow10 (-1000026) + 1) / 2 := by
      apply rat_lt_of_mul_lt_right h2pos
      rw [rat_mul_div_cancel _ _ (by decide), Rat.zero_mul]
      exact h0_lt
    rw [Rat.mul_one]
    have hsq := Rat.mul_lt_mul_of_pos_right hhalf_lt1 hhalf_pos
    rw [Rat.one_mul] at hsq
    exact rat_lt_trans hsq hhalf_lt1
  have hn_lt_1 : (n : Rat) < 1 := by
    have hmid' : (n : Rat) ≤ ((pow10 (-1000026) + 1) / 2) * ((pow10 (-1000026) + 1) / 2) * 1 := by
      simpa using hmid
    let rhs := ((pow10 (-1000026) + 1) / 2) * ((pow10 (-1000026) + 1) / 2) * 1
    have h1 := (Rat.le_iff (n : Rat) rhs).mp hmid'
    have h2 := (Rat.lt_iff rhs 1).mp hmid_lt1
    have hd : (0 : Int) < rhs.den := Int.natCast_pos.mpr rhs.den_pos
    have hnum_lt : rhs.num < rhs.den := by
      simpa [rat_num_one, rat_den_one] using h2
    have hnn : (n : Rat).num = n := by simp
    have hnd : (n : Rat).den = 1 := by simp
    rw [hnn, hnd, Int.ofNat_one, Int.mul_one] at h1
    refine (Rat.lt_iff (n : Rat) 1).mpr ?_
    rw [hnn, hnd, rat_num_one, rat_den_one, Int.ofNat_one, Int.mul_one, Int.mul_one]
    have : n * rhs.den < 1 * rhs.den := by omega
    exact Int.lt_of_mul_lt_mul_right this (Int.le_of_lt hd)
  have hlt1 := (Rat.lt_iff (n : Rat) 1).mp hn_lt_1
  have hnn : (n : Rat).num = n := by simp
  have hnd : (n : Rat).den = 1 := by simp
  rw [hnn, hnd, rat_num_one, rat_den_one, Int.ofNat_one, Int.mul_one, Int.mul_one] at hlt1
  omega

theorem decimalSqrtNearest_refuted : ¬ DecimalSqrtNearest :=
  fun h => decimalSqrtNearest_of_witness ((2 : Int) ^ (13301 * 3000000)) 3000000 (4004 * 3000000) (13301 * 3000000)
    rfl rfl rfl (Int.natCast_pow 2 (13301 * 3000000)).symm h

end PyLean.CoreLibs.CalStat.OpenRefutations
