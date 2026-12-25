import PyLean.Binary64.DtoaArith

/-!
`bigtens_rel`, `tens_sign_false`, and `quickScale_spec` (error bound and `[1, 10)` range
for `dtoaQuick` in `_Py_dg_dtoa`).
-/

namespace PyLean.Binary64

open F64

theorem bigtens_rel : ∀ j : Nat, j < 5 →
    (bigtens j).isFinite = true ∧ (bigtens j).sign = false ∧
      (1 - (if j = 0 then (0 : Rat) else 1) * pw (-53)) * ((10 ^ (16 * 2 ^ j) : Nat) : Rat) ≤ (bigtens j).toRat ∧
      (bigtens j).toRat ≤ (1 + (if j = 0 then (0 : Rat) else 1) * pw (-53)) * ((10 ^ (16 * 2 ^ j) : Nat) : Rat) := by
  intro j hj
  match j, hj with
  | 0, _ =>
    have h : (bigtens 0).isFinite = true ∧ (bigtens 0).sign = false ∧
        (1 - (0 : Rat) * pw (-53)) * ((10 ^ (16 * 2 ^ 0) : Nat) : Rat) ≤ (bigtens 0).toRat ∧
        (bigtens 0).toRat ≤ (1 + (0 : Rat) * pw (-53)) * ((10 ^ (16 * 2 ^ 0) : Nat) : Rat) := by
      decide +kernel
    simpa only [↓reduceIte] using h
  | 1, _ =>
    have hlo : pw (-1022) ≤ ((10 ^ 32 : Nat) : Rat) := by decide +kernel
    have hhi : ((10 ^ 32 : Nat) : Rat) < overflowLimit := by decide +kernel
    simpa [bigtens, F64.ofInt] using ofRat_rel_pos hlo hhi
  | 2, _ =>
    have hlo : pw (-1022) ≤ ((10 ^ 64 : Nat) : Rat) := by decide +kernel
    have hhi : ((10 ^ 64 : Nat) : Rat) < overflowLimit := by decide +kernel
    simpa [bigtens, F64.ofInt] using ofRat_rel_pos hlo hhi
  | 3, _ =>
    have hlo : pw (-1022) ≤ ((10 ^ 128 : Nat) : Rat) := by decide +kernel
    have hhi : ((10 ^ 128 : Nat) : Rat) < overflowLimit := by decide +kernel
    simpa [bigtens, F64.ofInt] using ofRat_rel_pos hlo hhi
  | 4, _ =>
    have hlo : pw (-1022) ≤ ((10 ^ 256 : Nat) : Rat) := by decide +kernel
    have hhi : ((10 ^ 256 : Nat) : Rat) < overflowLimit := by decide +kernel
    simpa [bigtens, F64.ofInt] using ofRat_rel_pos hlo hhi

theorem tens_sign_false (r : Nat) (hr : r ≤ 22) : (tens r).sign = false := by
  obtain ⟨htf, htr⟩ := tens_exact r (by omega)
  cases hc : (tens r).sign
  · rfl
  · exfalso; rw [toRat_of_finite htf, hc, ite_eq_left rfl] at htr
    have := Rat.mul_nonneg (Rat.natCast_nonneg (a := (tens r).mant)) (Rat.le_of_lt (pw_pos (tens r).lsbExp))
    have := natCast_pos' (Nat.pow_pos (by decide : 0 < 10) (n := r))
    grind

private theorem bigtens_fold_mul_spec (jmask : Nat) (hj : jmask < 32)
    (base : F64) (B : Rat) (c0 : Rat) (ieps0 : Nat)
    (hbf : base.isFinite = true) (hbs : base.sign = false)
    (hB_lo : pw (-1074) ≤ B)
    (hc0_lo : 0 ≤ c0) (hc0_hi : c0 ≤ 1)
    (hbl : (1 - c0 * pw (-53)) * B ≤ base.toRat)
    (hbh : base.toRat ≤ (1 + c0 * pw (-53)) * B)
    (he_hi : B * ((10 ^ (16 * jmask) : Nat) : Rat) < pw 1000) :
    let res := (List.range 5).foldl (fun (st : F64 × Nat) i =>
      if (jmask / 2 ^ i) &&& 1 != 0 then (F64.mul st.1 (bigtens i), st.2 + 1) else st) (base, ieps0)
    let P := ((10 ^ (16 * jmask) : Nat) : Rat)
    res.1.isFinite = true ∧ res.1.sign = false ∧
      ieps0 ≤ res.2 ∧ res.2 ≤ ieps0 + 5 ∧
      (1 - (c0 + ((res.2 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * P) ≤ res.1.toRat ∧
      res.1.toRat ≤ (1 + (c0 + ((res.2 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * P) := by
  let addExpFn (l : List Nat) : Nat :=
    l.foldl (fun acc i => if (jmask / 2 ^ i) &&& 1 != 0 then acc + 16 * 2 ^ i else acc) 0
  have hstep_gen : ∀ (idxs : List Nat) (st : F64 × Nat) (M : Nat),
      (∀ i ∈ idxs, i < 5) →
      st.1.isFinite = true → st.1.sign = false →
      ieps0 ≤ st.2 → st.2 + idxs.length ≤ ieps0 + 5 →
      pw (-1074) ≤ B * ((10 ^ M : Nat) : Rat) →
      B * ((10 ^ (M + addExpFn idxs) : Nat) : Rat) < pw 1000 →
      (1 - (c0 + ((st.2 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * ((10 ^ M : Nat) : Rat)) ≤ st.1.toRat →
      st.1.toRat ≤ (1 + (c0 + ((st.2 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * ((10 ^ M : Nat) : Rat)) →
      let res := idxs.foldl (fun (st : F64 × Nat) i =>
        if (jmask / 2 ^ i) &&& 1 != 0 then (F64.mul st.1 (bigtens i), st.2 + 1) else st) st
      res.1.isFinite = true ∧ res.1.sign = false ∧
        ieps0 ≤ res.2 ∧ res.2 ≤ ieps0 + 5 ∧
        (1 - (c0 + ((res.2 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * ((10 ^ (M + addExpFn idxs) : Nat) : Rat)) ≤ res.1.toRat ∧
        res.1.toRat ≤ (1 + (c0 + ((res.2 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * ((10 ^ (M + addExpFn idxs) : Nat) : Rat)) := by
    intro idxs
    induction idxs with
    | nil =>
      intro st M _ hsf hss hge hlen _ _ hsl hsh
      simp only [addExpFn, List.foldl_nil, Nat.add_zero, List.length_nil] at hlen ⊢
      exact ⟨hsf, hss, hge, hlen, hsl, hsh⟩
    | cons i is ih =>
      intro st M hlt5 hsf hss hge hlen hloM hhiM hsl hsh
      have hi5 : i < 5 := hlt5 i (by simp)
      have his5 : ∀ j ∈ is, j < 5 := fun j hj' => hlt5 j (by simp [hj'])
      have hfold_add : ∀ (l : List Nat) (a : Nat),
          l.foldl (fun acc j => if (jmask / 2 ^ j) &&& 1 != 0 then acc + 16 * 2 ^ j else acc) a =
          a + l.foldl (fun acc j => if (jmask / 2 ^ j) &&& 1 != 0 then acc + 16 * 2 ^ j else acc) 0 := by
        intro l; induction l with
        | nil => intro a; simp
        | cons x xs ihx =>
          intro a; simp only [List.foldl_cons]
          split
          · rw [ihx (a + 16 * 2 ^ x), ihx (0 + 16 * 2 ^ x)]; omega
          · exact ihx a
      by_cases hbit : (jmask / 2 ^ i) &&& 1 != 0
      · have hadd_c : addExpFn (i :: is) = 16 * 2 ^ i + addExpFn is := by
          dsimp only [addExpFn]; simp only [List.foldl_cons, hbit, ↓reduceIte]
          rw [hfold_add is (0 + 16 * 2 ^ i), Nat.zero_add]
        have hhiM_c : B * ((10 ^ (M + (16 * 2 ^ i + addExpFn is)) : Nat) : Rat) < pw 1000 := by
          rw [← hadd_c]; exact hhiM
        rw [hadd_c]
        simp only [List.foldl_cons, hbit, ↓reduceIte]
        obtain ⟨hbtf, hbts, hbtl, hbth⟩ := bigtens_rel i hi5
        have hbt_d : (if i = 0 then (0 : Rat) else 1) ≤ 1 := by split <;> decide
        have hbtl' : (1 - 1 * pw (-53)) * ((10 ^ (16 * 2 ^ i) : Nat) : Rat) ≤ (bigtens i).toRat := by
          have := Rat.mul_le_mul_of_nonneg_right
            (show 1 - 1 * pw (-53) ≤ 1 - (if i = 0 then (0 : Rat) else 1) * pw (-53) by
              have := Rat.mul_le_mul_of_nonneg_right hbt_d (Rat.le_of_lt (pw_pos (-53))); grind)
            (Rat.natCast_nonneg (a := 10 ^ (16 * 2 ^ i)))
          grind
        have hbth' : (bigtens i).toRat ≤ (1 + 1 * pw (-53)) * ((10 ^ (16 * 2 ^ i) : Nat) : Rat) := by
          have := Rat.mul_le_mul_of_nonneg_right
            (show 1 + (if i = 0 then (0 : Rat) else 1) * pw (-53) ≤ 1 + 1 * pw (-53) by
              have := Rat.mul_le_mul_of_nonneg_right hbt_d (Rat.le_of_lt (pw_pos (-53))); grind)
            (Rat.natCast_nonneg (a := 10 ^ (16 * 2 ^ i)))
          grind
        let c := c0 + ((st.2 - ieps0 : Nat) : Rat) * (33 / 16)
        have hc_lo : 0 ≤ c := by dsimp [c]; have := Rat.natCast_nonneg (a := st.2 - ieps0); grind
        have hc_hi : c + 1 ≤ 100 := by
          dsimp [c]
          have : ((st.2 - ieps0 : Nat) : Rat) ≤ 5 := by exact_mod_cast (by omega : st.2 - ieps0 ≤ 5)
          grind
        have hBM_pos : 0 < B * ((10 ^ M : Nat) : Rat) := rat_lt_of_lt_of_le (pw_pos (-1074)) hloM
        have hP_pos : 0 < ((10 ^ (16 * 2 ^ i) : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
        have hprod_eq : B * ((10 ^ M : Nat) : Rat) * ((10 ^ (16 * 2 ^ i) : Nat) : Rat) =
            B * ((10 ^ (M + 16 * 2 ^ i) : Nat) : Rat) := by
          rw [Nat.pow_add, Rat.natCast_mul]; grind
        have hp53 : pw (-53) ≤ mkRat 1 (10 ^ 15) := by decide +kernel
        have h100_le1 : (100 * mkRat 1 (10 ^ 15) : Rat) ≤ 1 := by decide +kernel
        have hc_p53 : c * pw (-53) ≤ 100 * mkRat 1 (10 ^ 15) := by
          have := Rat.mul_le_mul_of_nonneg_right (show c ≤ 100 by grind) (Rat.le_of_lt (pw_pos (-53)))
          have := Rat.mul_le_mul_of_nonneg_left hp53 (show (0 : Rat) ≤ 100 by decide)
          grind
        have hprod_lo : pw (-1022) ≤ (1 - c * pw (-53)) * (1 - 1 * pw (-53)) *
            (B * ((10 ^ M : Nat) : Rat) * ((10 ^ (16 * 2 ^ i) : Nat) : Rat)) := by
          have h10_16 : ((10 ^ 16 : Nat) : Rat) ≤ ((10 ^ (16 * 2 ^ i) : Nat) : Rat) := by
            exact_mod_cast Nat.pow_le_pow_right (by decide) (by have := Nat.one_le_two_pow (n := i); omega)
          have h1 : pw (-1074) * ((10 ^ 16 : Nat) : Rat) ≤
              B * ((10 ^ M : Nat) : Rat) * ((10 ^ (16 * 2 ^ i) : Nat) : Rat) := by
            calc pw (-1074) * ((10 ^ 16 : Nat) : Rat)
                ≤ B * ((10 ^ M : Nat) : Rat) * ((10 ^ 16 : Nat) : Rat) :=
                  Rat.mul_le_mul_of_nonneg_right hloM (by decide)
              _ ≤ _ := Rat.mul_le_mul_of_nonneg_left h10_16 (Rat.le_of_lt hBM_pos)
          have hcoef : (1 / 2 : Rat) ≤ (1 - c * pw (-53)) * (1 - 1 * pw (-53)) := by
            have hc1 : (1 / 2 : Rat) ≤ (1 - 100 * mkRat 1 (10 ^ 15)) * (1 - mkRat 1 (10 ^ 15)) := by decide +kernel
            have hnn1 : 0 ≤ 1 - c * pw (-53) := by grind
            have hle1 : 1 - mkRat 1 (10 ^ 15) ≤ 1 - 1 * pw (-53) := by grind
            have := Rat.mul_le_mul_of_nonneg_left hle1 hnn1
            have := Rat.mul_le_mul_of_nonneg_right (show 1 - 100 * mkRat 1 (10 ^ 15) ≤ 1 - c * pw (-53) by grind)
              (by decide +kernel : (0 : Rat) ≤ 1 - mkRat 1 (10 ^ 15))
            grind
          have h2 : pw (-1022) ≤ (1 / 2) * (pw (-1074) * ((10 ^ 16 : Nat) : Rat)) := by decide +kernel
          have := Rat.mul_le_mul_of_nonneg_right hcoef (Rat.le_of_lt (Rat.mul_pos hBM_pos hP_pos))
          have := Rat.mul_le_mul_of_nonneg_left h1 (show (0 : Rat) ≤ 1 / 2 by decide +kernel)
          grind
        have hprod_hi : (1 + c * pw (-53)) * (1 + 1 * pw (-53)) *
            (B * ((10 ^ M : Nat) : Rat) * ((10 ^ (16 * 2 ^ i) : Nat) : Rat)) < overflowLimit := by
          have hle_1000 : B * ((10 ^ (M + 16 * 2 ^ i) : Nat) : Rat) < pw 1000 := by
            have : ((10 ^ (M + 16 * 2 ^ i) : Nat) : Rat) ≤
                ((10 ^ (M + (16 * 2 ^ i + is.foldl (fun acc j => if (jmask / 2 ^ j) &&& 1 != 0 then acc + 16 * 2 ^ j else acc) 0)) : Nat) : Rat) := by
              exact_mod_cast Nat.pow_le_pow_right (by decide) (by omega)
            have hBnn : 0 ≤ B := Rat.le_trans (Rat.le_of_lt (pw_pos (-1074))) hB_lo
            have := Rat.mul_le_mul_of_nonneg_left this hBnn; grind
          have hcoef : (1 + c * pw (-53)) * (1 + 1 * pw (-53)) ≤ 2 := by
            have hc1 : (1 + 100 * mkRat 1 (10 ^ 15)) * (1 + mkRat 1 (10 ^ 15)) ≤ (2 : Rat) := by decide +kernel
            have := Rat.mul_le_mul_of_nonneg_right (show 1 + c * pw (-53) ≤ 1 + 100 * mkRat 1 (10 ^ 15) by grind)
              (show 0 ≤ 1 + 1 * pw (-53) by have := pw_pos (-53); grind)
            have := Rat.mul_le_mul_of_nonneg_left (show 1 + 1 * pw (-53) ≤ 1 + mkRat 1 (10 ^ 15) by grind)
              (by decide +kernel : (0 : Rat) ≤ 1 + 100 * mkRat 1 (10 ^ 15))
            grind
          rw [hprod_eq]
          have hpos_m : 0 < B * ((10 ^ (M + 16 * 2 ^ i) : Nat) : Rat) :=
            Rat.mul_pos (rat_lt_of_lt_of_le (pw_pos (-1074)) hB_lo)
              (natCast_pos' (Nat.pow_pos (by decide : 0 < 10) (n := M + 16 * 2 ^ i)))
          have := Rat.mul_le_mul_of_nonneg_right hcoef (Rat.le_of_lt hpos_m)
          have h2p : 2 * pw 1000 < overflowLimit := by
            rw [show 2 * pw 1000 = pw 1001 from (pw_succ 1000).symm]
            unfold overflowLimit
            have : pw 1001 = pw 31 * pw 970 := by rw [← pw_add]; congr 1
            rw [this]
            have : pw 31 < ((2 ^ 54 - 1 : Nat) : Rat) := by
              rw [show (31 : Int) = ((31 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast (by decide : 2 ^ 31 < 2 ^ 54 - 1)
            exact Rat.mul_lt_mul_of_pos_right this (pw_pos 970)
          grind
        obtain ⟨hmf, hms, hml, hmh⟩ := mul_rel_units hsf hss hbtf hbts hBM_pos hP_pos hc_lo (by decide)
          hc_hi hsl hsh hbtl' hbth' hprod_lo hprod_hi
        have hstep_c : c + 1 + 17 / 16 = c0 + ((st.2 + 1 - ieps0 : Nat) : Rat) * (33 / 16) := by
          dsimp [c]
          have : ((st.2 + 1 - ieps0 : Nat) : Rat) = ((st.2 - ieps0 : Nat) : Rat) + 1 := by
            exact_mod_cast (by omega : st.2 + 1 - ieps0 = st.2 - ieps0 + 1)
          rw [this]; grind
        rw [hstep_c, hprod_eq] at hml hmh
        have hloM' : pw (-1074) ≤ B * ((10 ^ (M + 16 * 2 ^ i) : Nat) : Rat) := by
          have : ((10 ^ M : Nat) : Rat) ≤ ((10 ^ (M + 16 * 2 ^ i) : Nat) : Rat) := by
            exact_mod_cast Nat.pow_le_pow_right (by decide) (by omega)
          have hBnn : 0 ≤ B := Rat.le_trans (Rat.le_of_lt (pw_pos (-1074))) hB_lo
          have := Rat.mul_le_mul_of_nonneg_left this hBnn; grind
        have hassoc : M + 16 * 2 ^ i + addExpFn is = M + (16 * 2 ^ i + addExpFn is) := by omega
        have hhiM' : B * ((10 ^ (M + 16 * 2 ^ i + addExpFn is) : Nat) : Rat) < pw 1000 := by
          rw [hassoc]; exact hhiM_c
        have hrec := ih (F64.mul st.1 (bigtens i), st.2 + 1) (M + 16 * 2 ^ i) his5
          hmf hms (by omega) (by simp only [List.length_cons] at hlen; omega) hloM'
          hhiM' hml hmh
        rw [hassoc] at hrec; exact hrec
      · have hadd_c : addExpFn (i :: is) = addExpFn is := by
          dsimp only [addExpFn]; simp only [List.foldl_cons, hbit, Bool.false_eq_true, ↓reduceIte]
        rw [hadd_c] at hhiM ⊢
        simp only [List.foldl_cons, hbit, Bool.false_eq_true, ↓reduceIte]
        exact ih st M his5 hsf hss hge
          (by simp only [List.length_cons] at hlen; omega) hloM hhiM hsl hsh
  have hsum_eq : (List.range 5).foldl (fun acc i => if (jmask / 2 ^ i) &&& 1 != 0 then acc + 16 * 2 ^ i else acc) 0 =
      16 * jmask := by
    have hbit_sum : ∀ m : Nat, m < 32 →
        (List.range 5).foldl (fun acc i => if (m / 2 ^ i) &&& 1 != 0 then acc + 16 * 2 ^ i else acc) 0 = 16 * m := by
      decide +kernel
    exact hbit_sum jmask hj
  have h10_0 : B * ((10 ^ 0 : Nat) : Rat) = B := by
    rw [Nat.pow_zero, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
  have hlo0 : pw (-1074) ≤ B * ((10 ^ 0 : Nat) : Rat) := by rw [h10_0]; exact hB_lo
  have hbl0 : (1 - (c0 + ((ieps0 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * ((10 ^ 0 : Nat) : Rat)) ≤ base.toRat := by
    rw [Nat.sub_self, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.add_zero, h10_0]; exact hbl
  have hbh0 : base.toRat ≤ (1 + (c0 + ((ieps0 - ieps0 : Nat) : Rat) * (33 / 16)) * pw (-53)) * (B * ((10 ^ 0 : Nat) : Rat)) := by
    rw [Nat.sub_self, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.add_zero, h10_0]; exact hbh
  have hadd_r : 0 + addExpFn (List.range 5) = 16 * jmask := by
    rw [Nat.zero_add]; exact hsum_eq
  have hres := hstep_gen (List.range 5) (base, ieps0) 0 (by simp [List.mem_range])
    hbf hbs (Nat.le_refl _) (by simp) hlo0 (by rw [hadd_r]; exact he_hi)
    hbl0 hbh0
  rw [hadd_r] at hres; exact hres

private theorem rat_lt_of_le_of_lt {a b c : Rat} (hab : a ≤ b) (hbc : b < c) : a < c :=
  Classical.byContradiction fun h => Rat.not_lt.2 (Rat.le_trans (Rat.not_lt.1 h) hab) hbc

private theorem div_unit_bounds {c d q : Rat}
    (hc0 : 0 ≤ c) (hc : c ≤ 4) (hd0 : 0 ≤ d) (hd : d ≤ 9)
    (hq_lo : (1 / 4 : Rat) ≤ q) (hq_hi : q < 10) :
    pw (-1022) ≤ (1 - c * pw (-53)) / (1 + d * pw (-53)) * q ∧
    (1 + c * pw (-53)) / (1 - d * pw (-53)) * q < overflowLimit := by
  have hp53_pos : 0 < pw (-53) := pw_pos (-53)
  have hp53_le : pw (-53) ≤ mkRat 1 (10 ^ 15) := by decide +kernel
  have hc_le : c * pw (-53) ≤ 4 * mkRat 1 (10 ^ 15) :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt hp53_pos))
      (Rat.mul_le_mul_of_nonneg_left hp53_le (by decide +kernel))
  have hd_le : d * pw (-53) ≤ 9 * mkRat 1 (10 ^ 15) :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hd (Rat.le_of_lt hp53_pos))
      (Rat.mul_le_mul_of_nonneg_left hp53_le (by decide +kernel))
  have hc_nn : 0 ≤ c * pw (-53) := Rat.mul_nonneg hc0 (Rat.le_of_lt hp53_pos)
  have hd_nn : 0 ≤ d * pw (-53) := Rat.mul_nonneg hd0 (Rat.le_of_lt hp53_pos)
  have hsub_c : 1 - 4 * mkRat 1 (10 ^ 15) ≤ 1 - c * pw (-53) := by
    simpa [Rat.sub_eq_add_neg] using Rat.add_le_add_left (c := 1).2 (Rat.neg_le_neg hc_le)
  have hadd_c : 1 + c * pw (-53) ≤ 1 + 4 * mkRat 1 (10 ^ 15) :=
    Rat.add_le_add_left.2 hc_le
  have hadd_d : 1 + d * pw (-53) ≤ 1 + 9 * mkRat 1 (10 ^ 15) :=
    Rat.add_le_add_left.2 hd_le
  have hsub_d : 1 - 9 * mkRat 1 (10 ^ 15) ≤ 1 - d * pw (-53) := by
    simpa [Rat.sub_eq_add_neg] using Rat.add_le_add_left (c := 1).2 (Rat.neg_le_neg hd_le)
  have hnum_c_nn : 0 ≤ 1 - 4 * mkRat 1 (10 ^ 15) := by decide +kernel
  have hden_d_pos : 0 < 1 + d * pw (-53) :=
    rat_lt_of_lt_of_le (by decide +kernel : (0 : Rat) < 1)
      (by simpa [Rat.add_zero] using Rat.add_le_add_left (c := 1).2 hd_nn)
  have hden_dmax_pos : 0 < 1 + 9 * mkRat 1 (10 ^ 15) := by decide +kernel
  have hden_smax_pos : 0 < 1 - 9 * mkRat 1 (10 ^ 15) := by decide +kernel
  have hden_s_pos : 0 < 1 - d * pw (-53) := rat_lt_of_lt_of_le hden_smax_pos hsub_d
  have hnum_p_nn : 0 ≤ 1 + c * pw (-53) :=
    Rat.le_trans (by decide +kernel : (0 : Rat) ≤ 1)
      (by simpa [Rat.add_zero] using Rat.add_le_add_left (c := 1).2 hc_nn)
  constructor
  · have hlo1 : pw (-1022) ≤ (1 - 4 * mkRat 1 (10 ^ 15)) / (1 + 9 * mkRat 1 (10 ^ 15)) * (1 / 4) := by decide +kernel
    have hinv := rat_inv_le_of_le hden_d_pos hadd_d
    have hfrac : (1 - 4 * mkRat 1 (10 ^ 15)) / (1 + 9 * mkRat 1 (10 ^ 15)) ≤
        (1 - c * pw (-53)) / (1 + d * pw (-53)) := by
      simp only [Rat.div_def]
      exact Rat.le_trans
        (Rat.mul_le_mul_of_nonneg_right hsub_c (Rat.le_of_lt (rat_inv_pos hden_dmax_pos)))
        (Rat.mul_le_mul_of_nonneg_left hinv (Rat.le_trans hnum_c_nn hsub_c))
    have hstep1 := Rat.mul_le_mul_of_nonneg_right hfrac (by decide +kernel : (0 : Rat) ≤ 1 / 4)
    have hstep2 := Rat.mul_le_mul_of_nonneg_left hq_lo
      (rat_div_nonneg (Rat.le_trans hnum_c_nn hsub_c) (Rat.le_of_lt hden_d_pos))
    exact Rat.le_trans hlo1 (Rat.le_trans hstep1 hstep2)
  · have hup : (1 + 4 * mkRat 1 (10 ^ 15)) / (1 - 9 * mkRat 1 (10 ^ 15)) * 10 < overflowLimit := by decide +kernel
    have hinv := rat_inv_le_of_le hden_smax_pos hsub_d
    have hfrac : (1 + c * pw (-53)) / (1 - d * pw (-53)) ≤
        (1 + 4 * mkRat 1 (10 ^ 15)) / (1 - 9 * mkRat 1 (10 ^ 15)) := by
      simp only [Rat.div_def]
      exact Rat.le_trans
        (Rat.mul_le_mul_of_nonneg_left hinv hnum_p_nn)
        (Rat.mul_le_mul_of_nonneg_right hadd_c (Rat.le_of_lt (rat_inv_pos hden_smax_pos)))
    have hstep1 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hq_hi)
      (rat_div_nonneg hnum_p_nn (Rat.le_of_lt hden_s_pos))
    have hstep2 := Rat.mul_le_mul_of_nonneg_right hfrac (by decide +kernel : (0 : Rat) ≤ 10)
    exact rat_lt_of_le_of_lt (Rat.le_trans hstep1 hstep2) hup

private theorem relax_rel_bounds {a b q y : Rat} (hab : a ≤ b) (hq : 0 < q)
    (hl : (1 - a * pw (-53)) * q ≤ y) (hh : y ≤ (1 + a * pw (-53)) * q) :
    (1 - b * pw (-53)) * q ≤ y ∧ y ≤ (1 + b * pw (-53)) * q := by
  have hp : a * pw (-53) ≤ b * pw (-53) :=
    Rat.mul_le_mul_of_nonneg_right hab (Rat.le_of_lt (pw_pos (-53)))
  have hsub : 1 - b * pw (-53) ≤ 1 - a * pw (-53) := by
    simpa [Rat.sub_eq_add_neg] using Rat.add_le_add_left (c := 1).2 (Rat.neg_le_neg hp)
  have hadd : 1 + a * pw (-53) ≤ 1 + b * pw (-53) := Rat.add_le_add_left.2 hp
  exact ⟨Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hsub (Rat.le_of_lt hq)) hl,
         Rat.le_trans hh (Rat.mul_le_mul_of_nonneg_right hadd (Rat.le_of_lt hq))⟩

/-- Error bound and `[1, 10)` range of `quickScale` for every positive finite nonzero `u`. -/
theorem quickScale_spec {u : F64} {k k1 : Int} {k_check : Bool}
    (hf : u.isFinite = true) (hs : u.sign = false) (hz : u.isZero = false)
    (hk_lo : -324 ≤ k) (hk_hi : k ≤ 308)
    (hu_lo : pow10Q k * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k + 1))
    (hkc_f : k_check = false → -1 ≤ k ∧ k ≤ 22 ∧ pow10Q k ≤ u.toRat)
    (hk_eq : k = k1 → u.toRat < pow10Q (k + 1) * (1 - mkRat 1 (10 ^ 9)))
    (hk_m1 : k = k1 - 1 → k_check = false ∧ -1 ≤ k ∧ k ≤ 21 ∧ u.toRat ≤ pow10Q (k + 1) * (1 - pw (-53)))
    (hk_cases : k = k1 ∨ k = k1 - 1) :
    let (u1, ieps) := quickScale u k
    u1.isFinite = true ∧ u1.sign = false ∧ 2 ≤ ieps ∧ ieps ≤ 7 ∧
      Rat.abs (u1.toRat - u.toRat / pow10Q k) ≤ ((ieps : Rat) - 1 / 2) * pw (-52) * (u.toRat / pow10Q k) ∧
      u1.toRat < 10 ∧
      (k_check = false → 1 ≤ u1.toRat) ∧
      (k_check = true → (1 / 5 : Rat) ≤ u1.toRat) := by
  have hu_pos : 0 < u.toRat := rat_lt_of_lt_of_le (Rat.mul_pos (pow10Q_pos k) (by decide +kernel)) hu_lo
  have hle_lt : ∀ {a b c : Rat}, a ≤ b → b < c → a < c := fun hab hbc =>
    Classical.byContradiction fun h => Rat.not_lt.2 (Rat.le_trans (Rat.not_lt.1 h) hab) hbc
  have h1m0 : (1 : Rat) - 0 * pw (-53) = 1 := by
    rw [Rat.zero_mul, Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
  have h1p0 : (1 : Rat) + 0 * pw (-53) = 1 := by
    rw [Rat.zero_mul, Rat.add_zero]
  have h10_lt : ∀ (n : Nat), n ≤ 15 → (tens n).isFinite = true ∧ (tens n).sign = false ∧ (tens n).toRat = ((10 ^ n : Nat) : Rat) := by
    intro n hn; obtain ⟨f, r⟩ := tens_exact n (by omega); exact ⟨f, tens_sign_false n (by omega), r⟩
  have h10_exact_mul : ∀ (a : Nat), a ≤ 6 →
      F64.mul (tens a) (bigtens 0) = tens (a + 16) := by
    intro a ha
    obtain ⟨taf, _, tar⟩ := h10_lt a (by omega)
    obtain ⟨btf, _, btl, bth⟩ := bigtens_rel 0 (by decide)
    have hbr : (bigtens 0).toRat = ((10 ^ 16 : Nat) : Rat) := by simp at btl bth; grind
    obtain ⟨t2f, t2r⟩ := tens_exact (a + 16) (by omega)
    have hprod_eq : (tens a).toRat * (bigtens 0).toRat = ((10 ^ (a + 16) : Nat) : Rat) := by
      rw [tar, hbr, Nat.pow_add, Rat.natCast_mul]
    have hpos_p : 0 < ((10 ^ (a + 16) : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
    rw [mul_of_finite taf btf, hprod_eq, ite_eq_right (Rat.ne_of_gt hpos_p)]
    have hrep : Rep binary64 ((10 ^ (a + 16) : Nat) : Rat) := by rw [← t2r]; exact toRat_rep t2f
    have hlim : Rat.abs ((10 ^ (a + 16) : Nat) : Rat) < overflowLimit := by rw [← t2r]; exact abs_toRat_lt t2f
    have hof_f : (ofRat ((10 ^ (a + 16) : Nat) : Rat)).isFinite = true := (ofRat_isFinite _).2 hlim
    have hof_r : (ofRat ((10 ^ (a + 16) : Nat) : Rat)).toRat = ((10 ^ (a + 16) : Nat) : Rat) := ofRat_exact hrep hlim
    apply toRat_inj hof_f t2f (by
      cases hc : (ofRat ((10 ^ (a + 16) : Nat) : Rat)).isZero
      · rfl
      · exfalso; rw [toRat_of_isZero hc] at hof_r; grind) (by rw [hof_r, t2r])
  have hbelow10_of_gap : ∀ (q : Rat), pw (-1022) ≤ q → q ≤ 10 * (1 - pw (-53)) → (ofRat q).toRat < 10 := by
    intro q hql hqh
    have hlim : q < overflowLimit := by
      have hp4 := pw_le_overflowLimit (e := 4) (by decide)
      have h10p : (10 : Rat) ≤ pw 4 := by decide +kernel
      have := pw_pos (-53); grind
    have hfin := (ofRat_isFinite q).2 (by rw [abs_of_nonneg (Rat.le_trans (Rat.le_of_lt (pw_pos (-1022))) hql)]; exact hlim)
    have h9_rep : Rep binary64 (10 - pw (-49)) := by
      refine ⟨10 * 2 ^ 49 - 1, -49, by decide, by decide, Or.inl ?_⟩
      have hsub : ((10 * 2 ^ 49 - 1 : Nat) : Rat) = ((10 * 2 ^ 49 : Nat) : Rat) - 1 := by
        have : ((10 * 2 ^ 49 - 1 : Nat) : Rat) + 1 = ((10 * 2 ^ 49 : Nat) : Rat) := by
          exact_mod_cast (by decide : 10 * 2 ^ 49 - 1 + 1 = 10 * 2 ^ 49)
        grind
      rw [hsub, Rat.natCast_mul, ← pw_natCast 49]
      have : pw 49 * pw (-49) = 1 := by rw [← pw_add]; exact pw_zero
      grind
    have hq_lt_mid : q < 10 - pw (-50) := by
      have : pw (-50) < 10 * pw (-53) := by decide +kernel
      grind
    refine Classical.byContradiction fun hc => ?_
    have hge10 : 10 ≤ (ofRat q).toRat := by grind
    have hnear := ofRat_nearest_rep q hfin h9_rep
    have ha1 : Rat.abs (q - (ofRat q).toRat) = (ofRat q).toRat - q := by
      rw [abs_of_nonpos (by grind)]; grind
    have ha2 : Rat.abs (q - (10 - pw (-49))) ≤ 10 - pw (-50) - (10 - pw (-49)) ∨
        Rat.abs (q - (10 - pw (-49))) = (10 - pw (-49)) - q := by
      rw [abs_eq_ite]; split
      · right; grind
      · left; grind
    have h2 : pw (-49) = 2 * pw (-50) := by rw [show (-49 : Int) = (-50) + 1 by omega, pw_succ]
    rcases ha2 with hl | hr
    · rw [ha1] at hnear; grind
    · rw [ha1, hr] at hnear; grind
  have h1_le_of_ge1 : ∀ (q : Rat), 1 ≤ q → q < 11 → 1 ≤ (ofRat q).toRat := by
    intro q h1 h11
    have hlim : Rat.abs q < overflowLimit := by
      rw [abs_of_nonneg (by grind)]
      have hp4 := pw_le_overflowLimit (e := 4) (by decide)
      have h11p : (11 : Rat) ≤ pw 4 := by decide +kernel
      grind
    exact ofRat_ge_of_rep' ⟨1, 0, by decide, by decide, Or.inl (by rw [pw_zero, Rat.mul_one]; rfl)⟩ h1 ((ofRat_isFinite q).2 hlim)
  have hfinish_range : ∀ (u1 : F64) (ieps : Nat),
      u1.isFinite = true → u1.sign = false → 2 ≤ ieps → ieps ≤ 7 →
      (1 - ((2 * ieps - 1 : Nat) : Rat) * pw (-53)) * (u.toRat / pow10Q k) ≤ u1.toRat →
      u1.toRat ≤ (1 + ((2 * ieps - 1 : Nat) : Rat) * pw (-53)) * (u.toRat / pow10Q k) →
      (k = k1 - 1 → u1.toRat < 10) →
      (k_check = false → 1 ≤ u1.toRat) →
      u1.isFinite = true ∧ u1.sign = false ∧ 2 ≤ ieps ∧ ieps ≤ 7 ∧
        Rat.abs (u1.toRat - u.toRat / pow10Q k) ≤ ((ieps : Rat) - 1 / 2) * pw (-52) * (u.toRat / pow10Q k) ∧
        u1.toRat < 10 ∧
        (k_check = false → 1 ≤ u1.toRat) ∧
        (k_check = true → (1 / 5 : Rat) ≤ u1.toRat) := by
    intro u1 ieps h1f h1s h2i h7i hlo_u hhi_u hm1_lt hkc1
    have hpow_eq : ((2 * ieps - 1 : Nat) : Rat) * pw (-53) = ((ieps : Rat) - 1 / 2) * pw (-52) := by
      have : ((2 * ieps - 1 : Nat) : Rat) = 2 * (ieps : Rat) - 1 := by
        have : ((2 * ieps - 1 : Nat) : Rat) + 1 = 2 * (ieps : Rat) := by
          exact_mod_cast (by omega : 2 * ieps - 1 + 1 = 2 * ieps)
        grind
      have hp52 : pw (-52) = 2 * pw (-53) := by rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]
      rw [this, hp52]; grind
    have hq_pos : 0 < u.toRat / pow10Q k := rat_div_pos hu_pos (pow10Q_pos k)
    have herr : Rat.abs (u1.toRat - u.toRat / pow10Q k) ≤ ((ieps : Rat) - 1 / 2) * pw (-52) * (u.toRat / pow10Q k) := by
      rw [← hpow_eq, abs_eq_ite]; split <;> grind
    have hrel_small : ((ieps : Rat) - 1 / 2) * pw (-52) ≤ mkRat 1 (10 ^ 12) := by
      have : (ieps : Rat) ≤ 7 := by exact_mod_cast h7i
      have hp52 : (7 : Rat) * pw (-52) ≤ mkRat 1 (10 ^ 12) := by decide +kernel
      have := Rat.mul_le_mul_of_nonneg_right (show (ieps : Rat) - 1 / 2 ≤ 7 by grind) (Rat.le_of_lt (pw_pos (-52)))
      grind
    have hlt10 : u1.toRat < 10 := by
      rcases hk_cases with h | h
      · have hq_lt : u.toRat / pow10Q k < 10 * (1 - mkRat 1 (10 ^ 9)) := by
          rw [Rat.div_lt_iff (pow10Q_pos k)]
          calc u.toRat < pow10Q (k + 1) * (1 - mkRat 1 (10 ^ 9)) := hk_eq h
            _ = 10 * (1 - mkRat 1 (10 ^ 9)) * pow10Q k := by rw [pow10Q_succ]; grind
        have hcoef_le : 1 + ((ieps : Rat) - 1 / 2) * pw (-52) ≤ 1 + mkRat 1 (10 ^ 12) :=
          Rat.add_le_add_left.2 hrel_small
        have h1 : (1 + ((ieps : Rat) - 1 / 2) * pw (-52)) * (10 * (1 - mkRat 1 (10 ^ 9))) < 10 := by
          have hc1 : (1 + mkRat 1 (10 ^ 12)) * (10 * (1 - mkRat 1 (10 ^ 9))) < 10 := by decide +kernel
          have hle := Rat.mul_le_mul_of_nonneg_right hcoef_le
            (by decide +kernel : (0 : Rat) ≤ 10 * (1 - mkRat 1 (10 ^ 9)))
          exact hle_lt hle hc1
        have hnn : 0 ≤ 1 + ((ieps : Rat) - 1 / 2) * pw (-52) := by
          have hp := pw_pos (-52)
          have h2r : (2 : Rat) ≤ (ieps : Rat) := by exact_mod_cast h2i
          have hsub_nn : 0 ≤ (ieps : Rat) - 1 / 2 := by
            have h12 : (1 / 2 : Rat) ≤ 2 := by decide +kernel
            have hle : (1 / 2 : Rat) ≤ (ieps : Rat) := Rat.le_trans h12 h2r
            simpa [Rat.sub_eq_add_neg, Rat.add_neg_cancel] using Rat.add_le_add_right (c := -(1 / 2)).2 hle
          have hmul : 0 ≤ ((ieps : Rat) - 1 / 2) * pw (-52) := Rat.mul_nonneg hsub_nn (Rat.le_of_lt hp)
          exact Rat.le_trans (by decide +kernel : (0 : Rat) ≤ 1)
            (by simpa [Rat.add_zero] using Rat.add_le_add_left (c := 1).2 hmul)
        have hmul_le := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hq_lt) hnn
        rw [hpow_eq] at hhi_u
        exact hle_lt (Rat.le_trans hhi_u hmul_le) h1
      · exact hm1_lt h
    have hge15 : k_check = true → (1 / 5 : Rat) ≤ u1.toRat := by
      intro _
      have hq_ge : (1 / 4 : Rat) ≤ u.toRat / pow10Q k := by
        rw [rat_le_div_iff (pow10Q_pos k)]
        rw [Rat.mul_comm]; exact hu_lo
      have hsub_le : 1 - mkRat 1 (10 ^ 12) ≤ 1 - ((ieps : Rat) - 1 / 2) * pw (-52) := by
        have := Rat.neg_le_neg hrel_small
        simpa [Rat.sub_eq_add_neg] using Rat.add_le_add_left.2 this
      have h1 : (1 / 5 : Rat) ≤ (1 - ((ieps : Rat) - 1 / 2) * pw (-52)) * (1 / 4) := by
        have hc1 : (1 / 5 : Rat) ≤ (1 - mkRat 1 (10 ^ 12)) * (1 / 4) := by decide +kernel
        have hle := Rat.mul_le_mul_of_nonneg_right hsub_le (by decide +kernel : (0 : Rat) ≤ 1 / 4)
        exact Rat.le_trans hc1 hle
      have hmk1 : (0 : Rat) ≤ 1 - mkRat 1 (10 ^ 12) := by decide +kernel
      have hmul_le := Rat.mul_le_mul_of_nonneg_left hq_ge (Rat.le_trans hmk1 hsub_le)
      rw [hpow_eq] at hlo_u
      exact Rat.le_trans h1 (Rat.le_trans hmul_le hlo_u)
    exact ⟨h1f, h1s, h2i, h7i, herr, hlt10, hkc1, hge15⟩
  unfold quickScale
  by_cases hpos : 0 < k
  · simp only [hpos, ↓reduceIte]
    let k' := k.toNat
    have hk'_eq : (k' : Int) = k := by omega
    have hk'_bd : 1 ≤ k' ∧ k' ≤ 308 := by omega
    have hk_mod : k' &&& 0xf = k' % 16 := by
      rw [show (0xf : Nat) = 2 ^ 4 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
    have hk_lo_lt : k' &&& 0xf ≤ 15 := by omega
    obtain ⟨ds0f, ds0s, ds0r⟩ := h10_lt (k' &&& 0xf) hk_lo_lt
    let j0 := k' / 16
    have hj0_le : j0 ≤ 19 := by omega
    have hpow_k : pow10Q k = ((10 ^ k' : Nat) : Rat) := by rw [← hk'_eq, pow10Q_natCast]
    have hq_lt10 : u.toRat / pow10Q k < 10 := by
      rw [Rat.div_lt_iff (pow10Q_pos k)]; simpa [pow10Q_succ] using hu_hi
    have hq_ge14 : (1 / 4 : Rat) ≤ u.toRat / pow10Q k := by
      rw [rat_le_div_iff (pow10Q_pos k)]; grind
    have hds_hi : ∀ m : Nat, m ≤ 255 → ((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ m : Nat) : Rat) < pw 1000 := by
      intro m hm
      rw [← Rat.natCast_mul, ← Nat.pow_add]
      have : ((10 ^ ((k' &&& 0xf) + m) : Nat) : Rat) ≤ ((10 ^ 270 : Nat) : Rat) := by
        exact_mod_cast Nat.pow_le_pow_right (by decide) (by omega)
      have : ((10 ^ 270 : Nat) : Rat) < pw 1000 := by decide +kernel
      grind
    by_cases hbl : (j0 &&& Bletch) != 0
    · have hbl_t : ((k.toNat / 16 &&& Bletch) != 0) = true := by simpa [j0, k'] using hbl
      simp only [hbl_t, ↓reduceIte]
      have hj0_ge16 : 16 ≤ j0 :=
        (by decide +kernel : ∀ m : Nat, m ≤ 19 → (m &&& Bletch != 0) = true → 16 ≤ m) j0 hj0_le hbl
      have hj1_lt4 : j0 &&& (Bletch - 1) < 4 := by
        have hB : Bletch - 1 = 15 := rfl
        rw [hB, show (15 : Nat) = 2 ^ 4 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]; omega
      have hsplit_k : k' = 256 + ((k' &&& 0xf) + 16 * (j0 &&& (Bletch - 1))) := by
        have hB : Bletch - 1 = 15 := rfl
        rw [hk_mod, hB, show (15 : Nat) = 2 ^ 4 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]; omega
      obtain ⟨b4f, b4s, b4l, b4h⟩ := bigtens_rel 4 (by decide)
      have hb4_e : (if (4 : Nat) = 0 then (0 : Rat) else 1) = 1 := rfl
      rw [hb4_e] at b4l b4h
      have hU_lo : (1 / 4 : Rat) ≤ u.toRat / ((10 ^ 256 : Nat) : Rat) := by
        have h1 : pow10Q k = ((10 ^ 256 : Nat) : Rat) * ((10 ^ ((k' &&& 0xf) + 16 * (j0 &&& (Bletch - 1))) : Nat) : Rat) := by
          rw [hpow_k, ← Rat.natCast_mul, ← Nat.pow_add, ← hsplit_k]
        have hge1 : (1 : Rat) ≤ ((10 ^ ((k' &&& 0xf) + 16 * (j0 &&& (Bletch - 1))) : Nat) : Rat) := by
          exact_mod_cast Nat.one_le_pow _ 10 (by decide)
        rw [rat_le_div_iff (natCast_pos' (Nat.pow_pos (by decide)))]
        have : ((10 ^ 256 : Nat) : Rat) * (1 / 4) ≤ pow10Q k * (1 / 4) := by
          rw [h1]; have := Rat.mul_le_mul_of_nonneg_left hge1 (Rat.natCast_nonneg (a := 10 ^ 256)); grind
        grind
      have hU_hi : u.toRat / ((10 ^ 256 : Nat) : Rat) < ((10 ^ 53 : Nat) : Rat) := by
        rw [Rat.div_lt_iff (natCast_pos' (Nat.pow_pos (by decide)))]
        have : pow10Q (k + 1) ≤ ((10 ^ 309 : Nat) : Rat) := by
          rw [show k + 1 = ((k' + 1 : Nat) : Int) by omega, pow10Q_natCast]
          exact_mod_cast Nat.pow_le_pow_right (by decide) (by omega)
        have : ((10 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat) = ((10 ^ 309 : Nat) : Rat) := by
          rw [← Rat.natCast_mul, ← Nat.pow_add]
        grind
      obtain ⟨u1f, u1s, u1l, u1h⟩ := div_rel_units (c := 0) (d := 1) hf hs b4f b4s hu_pos
        (natCast_pos' (Nat.pow_pos (by decide : 0 < 10) (n := 256)))
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by rw [h1m0, Rat.one_mul]; exact Rat.le_refl)
        (by rw [h1p0, Rat.one_mul]; exact Rat.le_refl) b4l b4h
        (by have h1 : pw (-1022) ≤ (1 - 0 * pw (-53)) / (1 + 1 * pw (-53)) * (1 / 4) := by decide +kernel
            exact Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_left hU_lo (by decide +kernel)))
        (by have h1 : (1 + 0 * pw (-53)) / (1 - 1 * pw (-53)) * ((10 ^ 53 : Nat) : Rat) < overflowLimit := by decide +kernel
            exact hle_lt (Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hU_hi) (by decide +kernel)) h1)
      have hds_res := bigtens_fold_mul_spec (j0 &&& (Bletch - 1)) (by omega) (tens (k' &&& 0xf))
        ((10 ^ (k' &&& 0xf) : Nat) : Rat) 0 3 ds0f ds0s
        (by have : pw (-1074) ≤ 1 := by decide +kernel
            have : (1 : Rat) ≤ ((10 ^ (k' &&& 0xf) : Nat) : Rat) := by exact_mod_cast Nat.one_le_pow _ 10 (by decide)
            grind)
        (by decide +kernel) (by decide +kernel)
        (by rw [ds0r, h1m0, Rat.one_mul]; exact Rat.le_refl)
        (by rw [ds0r, h1p0, Rat.one_mul]; exact Rat.le_refl) (hds_hi _ (by omega))
      dsimp only at hds_res
      obtain ⟨dsf, dss, die_lo, die_hi, dsl, dsh⟩ := hds_res
      generalize hfold : (List.range 5).foldl (fun (st : F64 × Nat) i =>
        if ((j0 &&& (Bletch - 1)) / 2 ^ i) &&& 1 != 0 then (F64.mul st.1 (bigtens i), st.2 + 1) else st)
        (tens (k' &&& 0xf), 3) = dPair at dsf dss die_lo die_hi dsl dsh ⊢
      let b := dPair.2 - 3
      have hb_le2 : b ≤ 2 := by
        have hpop : ∀ m : Nat, m < 4 →
            ((List.range 5).foldl (fun (n : Nat) i => if (m / 2 ^ i) &&& 1 != 0 then n + 1 else n) 3) - 3 ≤ 2 := by
          decide +kernel
        have hfst : ∀ (l : List Nat) (st : F64 × Nat),
            (l.foldl (fun (s : F64 × Nat) i => if ((j0 &&& (Bletch - 1)) / 2 ^ i) &&& 1 != 0 then (F64.mul s.1 (bigtens i), s.2 + 1) else s) st).2 =
            l.foldl (fun n i => if ((j0 &&& (Bletch - 1)) / 2 ^ i) &&& 1 != 0 then n + 1 else n) st.2 := by
          intro l; induction l with
          | nil => intro _; rfl
          | cons x xs ihx => intro st; simp only [List.foldl_cons]; split <;> exact ihx _
        have hsnd := congrArg Prod.snd hfold; rw [hfst] at hsnd
        change dPair.2 - 3 ≤ 2; rw [← hsnd]; exact hpop (j0 &&& (Bletch - 1)) hj1_lt4
      have hratio_eq : u.toRat / ((10 ^ 256 : Nat) : Rat) /
          (((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ (16 * (j0 &&& (Bletch - 1))) : Nat) : Rat)) =
          u.toRat / pow10Q k := by
        have hpk : pow10Q k = ((10 ^ 256 : Nat) : Rat) * (((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ (16 * (j0 &&& (Bletch - 1))) : Nat) : Rat)) := by
          rw [hpow_k, ← Rat.natCast_mul, ← Rat.natCast_mul, ← Nat.pow_add, ← Nat.pow_add, ← hsplit_k]
        rw [hpk]
        have h1 : ((10 ^ 256 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        have h2 : ((10 ^ (k' &&& 0xf) : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        have h3 : ((10 ^ (16 * (j0 &&& (Bletch - 1))) : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        simp only [Rat.div_def]
        have hi : (((10 ^ 256 : Nat) : Rat) * (((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ (16 * (j0 &&& (Bletch - 1))) : Nat) : Rat)))⁻¹ =
            ((10 ^ 256 : Nat) : Rat)⁻¹ * (((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ (16 * (j0 &&& (Bletch - 1))) : Nat) : Rat))⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by grind)
        rw [hi]; grind
      have hXp : 0 < u.toRat / ((10 ^ 256 : Nat) : Rat) := rat_div_pos hu_pos (natCast_pos' (Nat.pow_pos (by decide)))
      have hYp : 0 < ((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ (16 * (j0 &&& (Bletch - 1))) : Nat) : Rat) :=
        Rat.mul_pos (natCast_pos' (Nat.pow_pos (by decide))) (natCast_pos' (Nat.pow_pos (by decide)))
      have hbr2 : (b : Rat) ≤ 2 := by exact_mod_cast hb_le2
      have hd_nn : 0 ≤ 0 + (b : Rat) * (33 / 16) := by
        rw [Rat.zero_add]; exact Rat.mul_nonneg Rat.natCast_nonneg (by decide +kernel)
      have hd_le9 : 0 + (b : Rat) * (33 / 16) ≤ 9 := by
        rw [Rat.zero_add]; exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hbr2 (by decide +kernel)) (by decide +kernel)
      have hdb := div_unit_bounds (c := 33 / 16) (d := 0 + (b : Rat) * (33 / 16))
        (by decide +kernel) (by decide +kernel) hd_nn hd_le9 hq_ge14 hq_lt10
      obtain ⟨resf, ress, resl, resh⟩ := div_rel_units (c := 33 / 16) (d := 0 + (b : Rat) * (33 / 16))
        u1f u1s dsf dss hXp hYp
        (by decide +kernel) hd_nn
        (Rat.le_trans (Rat.add_le_add_left.2 hd_le9) (by decide +kernel))
        (by rw [show (0 + 1 + 17 / 16 : Rat) = 33 / 16 by decide +kernel] at u1l; exact u1l)
        (by rw [show (0 + 1 + 17 / 16 : Rat) = 33 / 16 by decide +kernel] at u1h; exact u1h)
        (by simpa using dsl) (by simpa using dsh)
        (by rw [hratio_eq]; exact hdb.1)
        (by rw [hratio_eq]; exact hdb.2)
      rw [hratio_eq] at resl resh
      have hbudget : 33 / 16 + (0 + (b : Rat) * (33 / 16)) + 17 / 16 ≤ ((2 * dPair.2 - 1 : Nat) : Rat) := by
        have hbr : (b : Rat) ≤ 2 := by exact_mod_cast hb_le2
        have hdr : ((2 * dPair.2 - 1 : Nat) : Rat) = 5 + 2 * (b : Rat) := by
          exact_mod_cast (by omega : 2 * dPair.2 - 1 = 5 + 2 * b)
        rw [hdr, Rat.zero_add]
        have hmul_b : (b : Rat) * (1 / 16) ≤ 2 * (1 / 16) :=
          Rat.mul_le_mul_of_nonneg_right hbr (by decide +kernel)
        have h33 : (b : Rat) * (33 / 16) = 2 * (b : Rat) + (b : Rat) * (1 / 16) := by
          rw [show (33 / 16 : Rat) = 2 + 1 / 16 by decide +kernel, Rat.mul_add, Rat.mul_comm (b : Rat) 2]
        have hlhs : 33 / 16 + (b : Rat) * (33 / 16) + 17 / 16 = 50 / 16 + 2 * (b : Rat) + (b : Rat) * (1 / 16) := by
          rw [h33]
          rw [show (33 / 16 : Rat) + (2 * (b : Rat) + (b : Rat) * (1 / 16)) + 17 / 16 =
            ((33 / 16 : Rat) + 17 / 16) + 2 * (b : Rat) + (b : Rat) * (1 / 16) by
              simp [Rat.add_assoc, Rat.add_comm, Rat.add_left_comm],
            show (33 / 16 : Rat) + 17 / 16 = 50 / 16 by decide +kernel]
        rw [hlhs]
        calc 50 / 16 + 2 * (b : Rat) + (b : Rat) * (1 / 16)
            ≤ 50 / 16 + 2 * (b : Rat) + 2 * (1 / 16) := Rat.add_le_add_left.2 hmul_b
          _ = 52 / 16 + 2 * (b : Rat) := by
              rw [show (50 / 16 : Rat) + 2 * (b : Rat) + 2 * (1 / 16) =
                ((50 / 16 : Rat) + 2 * (1 / 16)) + 2 * (b : Rat) by
                  simp [Rat.add_assoc, Rat.add_comm, Rat.add_left_comm],
                show (50 / 16 : Rat) + 2 * (1 / 16) = 52 / 16 by decide +kernel]
          _ ≤ 5 + 2 * (b : Rat) := Rat.add_le_add_right.2 (by decide +kernel)
      obtain ⟨hbud_l, hbud_h⟩ := relax_rel_bounds hbudget (rat_div_pos hu_pos (pow10Q_pos k)) resl resh
      exact hfinish_range _ dPair.2 resf ress (by omega) (by omega) hbud_l hbud_h
        (fun hm1 => by exfalso; have := (hk_m1 hm1).2.2.1; omega)
        (fun hkf => by exfalso; have := (hkc_f hkf).2.1; omega)
    · have hbl_f : ((k.toNat / 16 &&& Bletch) != 0) = false :=
        Bool.eq_false_iff.2 (fun h => hbl h)
      simp only [hbl_f, Bool.false_eq_true, ↓reduceIte]
      have hj0_lt16 : j0 < 16 :=
        (by decide +kernel : ∀ m : Nat, m ≤ 19 → (m &&& Bletch != 0) = false → m < 16)
          j0 hj0_le hbl_f
      have hsplit_k : k' = (k' &&& 0xf) + 16 * j0 := by rw [hk_mod]; omega
      have hds_res := bigtens_fold_mul_spec j0 (by omega) (tens (k' &&& 0xf))
        ((10 ^ (k' &&& 0xf) : Nat) : Rat) 0 2 ds0f ds0s
        (by have : pw (-1074) ≤ 1 := by decide +kernel
            have : (1 : Rat) ≤ ((10 ^ (k' &&& 0xf) : Nat) : Rat) := by exact_mod_cast Nat.one_le_pow _ 10 (by decide)
            grind)
        (by decide +kernel) (by decide +kernel)
        (by rw [ds0r, h1m0, Rat.one_mul]; exact Rat.le_refl)
        (by rw [ds0r, h1p0, Rat.one_mul]; exact Rat.le_refl) (hds_hi _ (by omega))
      dsimp only at hds_res
      obtain ⟨dsf, dss, die_lo, die_hi, dsl, dsh⟩ := hds_res
      generalize hfold : (List.range 5).foldl (fun (st : F64 × Nat) i =>
        if (j0 / 2 ^ i) &&& 1 != 0 then (F64.mul st.1 (bigtens i), st.2 + 1) else st)
        (tens (k' &&& 0xf), 2) = dPair at dsf dss die_lo die_hi dsl dsh ⊢
      let b := dPair.2 - 2
      have hb_le4 : b ≤ 4 := by
        have hpop : ∀ m : Nat, m < 16 →
            ((List.range 5).foldl (fun (n : Nat) i => if (m / 2 ^ i) &&& 1 != 0 then n + 1 else n) 2) - 2 ≤ 4 := by
          decide +kernel
        have hfst : ∀ (l : List Nat) (st : F64 × Nat),
            (l.foldl (fun (s : F64 × Nat) i => if (j0 / 2 ^ i) &&& 1 != 0 then (F64.mul s.1 (bigtens i), s.2 + 1) else s) st).2 =
            l.foldl (fun n i => if (j0 / 2 ^ i) &&& 1 != 0 then n + 1 else n) st.2 := by
          intro l; induction l with
          | nil => intro _; rfl
          | cons x xs ihx => intro st; simp only [List.foldl_cons]; split <;> exact ihx _
        have hsnd := congrArg Prod.snd hfold; rw [hfst] at hsnd
        change dPair.2 - 2 ≤ 4; rw [← hsnd]; exact hpop j0 hj0_lt16
      have hdenom_eq : ((10 ^ (k' &&& 0xf) : Nat) : Rat) * ((10 ^ (16 * j0) : Nat) : Rat) = pow10Q k := by
        rw [hpow_k, ← Rat.natCast_mul, ← Nat.pow_add, ← hsplit_k]
      rw [hdenom_eq] at dsl dsh
      have hbr4 : (b : Rat) ≤ 4 := by exact_mod_cast hb_le4
      have hd_nn : 0 ≤ 0 + (b : Rat) * (33 / 16) := by
        rw [Rat.zero_add]; exact Rat.mul_nonneg Rat.natCast_nonneg (by decide +kernel)
      have hd_le9 : 0 + (b : Rat) * (33 / 16) ≤ 9 := by
        rw [Rat.zero_add]; exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hbr4 (by decide +kernel)) (by decide +kernel)
      have hdb := div_unit_bounds (c := 0) (d := 0 + (b : Rat) * (33 / 16))
        (by decide +kernel) (by decide +kernel) hd_nn hd_le9 hq_ge14 hq_lt10
      obtain ⟨resf, ress, resl, resh⟩ := div_rel_units (c := 0) (d := 0 + (b : Rat) * (33 / 16))
        hf hs dsf dss hu_pos (pow10Q_pos k)
        (by decide +kernel) hd_nn
        (Rat.le_trans (Rat.add_le_add_left.2 hd_le9) (by decide +kernel))
        (by rw [h1m0, Rat.one_mul]; exact Rat.le_refl)
        (by rw [h1p0, Rat.one_mul]; exact Rat.le_refl)
        dsl dsh hdb.1 hdb.2
      have hbudget : 0 + (0 + (b : Rat) * (33 / 16)) + 17 / 16 ≤ ((2 * dPair.2 - 1 : Nat) : Rat) := by
        have hbr : (b : Rat) ≤ 4 := by exact_mod_cast hb_le4
        have hdr : ((2 * dPair.2 - 1 : Nat) : Rat) = 3 + 2 * (b : Rat) := by
          exact_mod_cast (by omega : 2 * dPair.2 - 1 = 3 + 2 * b)
        rw [hdr, Rat.zero_add, Rat.zero_add]
        have hmul_b : (b : Rat) * (1 / 16) ≤ 4 * (1 / 16) :=
          Rat.mul_le_mul_of_nonneg_right hbr (by decide +kernel)
        have hlhs : (b : Rat) * (33 / 16) + 17 / 16 = 17 / 16 + 2 * (b : Rat) + (b : Rat) * (1 / 16) := by
          rw [show (33 / 16 : Rat) = 2 + 1 / 16 by decide +kernel, Rat.mul_add, Rat.mul_comm (b : Rat) 2]
          simp [Rat.add_assoc, Rat.add_comm, Rat.add_left_comm]
        rw [hlhs]
        calc 17 / 16 + 2 * (b : Rat) + (b : Rat) * (1 / 16)
            ≤ 17 / 16 + 2 * (b : Rat) + 4 * (1 / 16) := Rat.add_le_add_left.2 hmul_b
          _ = 21 / 16 + 2 * (b : Rat) := by
              rw [show (17 / 16 : Rat) + 2 * (b : Rat) + 4 * (1 / 16) =
                ((17 / 16 : Rat) + 4 * (1 / 16)) + 2 * (b : Rat) by
                  simp [Rat.add_assoc, Rat.add_comm, Rat.add_left_comm],
                show (17 / 16 : Rat) + 4 * (1 / 16) = 21 / 16 by decide +kernel]
          _ ≤ 3 + 2 * (b : Rat) := Rat.add_le_add_right.2 (by decide +kernel)
      obtain ⟨hbud_l, hbud_h⟩ := relax_rel_bounds hbudget (rat_div_pos hu_pos (pow10Q_pos k)) resl resh
      have hds_exact_22 : k' ≤ 22 → dPair.1 = tens k' := by
        intro hk22
        by_cases hj0z : j0 = 0
        · have h1 : k' &&& 0xf = k' := by omega
          have h2 : dPair.1 = tens (k' &&& 0xf) := by
            have := congrArg Prod.fst hfold
            rw [← this]; simp [hj0z, List.range, List.range.loop]
          rw [h2, h1]
        · have hj01 : j0 = 1 := by omega
          have ha : k' &&& 0xf ≤ 6 := by omega
          have h2 : dPair.1 = F64.mul (tens (k' &&& 0xf)) (bigtens 0) := by
            have := congrArg Prod.fst hfold
            rw [← this]; simp [hj01, List.range, List.range.loop]
          rw [h2, h10_exact_mul (k' &&& 0xf) ha, show (k' &&& 0xf) + 16 = k' by omega]
      exact hfinish_range _ dPair.2 resf ress (by omega) (by omega) hbud_l hbud_h
        (fun hm1 => by
          obtain ⟨_, _, hk21, hubd⟩ := hk_m1 hm1
          rw [hds_exact_22 (by omega)]; clear hfold
          obtain ⟨tf, tr⟩ := tens_exact k' (by omega)
          have htz : (tens k').isZero = false := by
            cases hc : (tens k').isZero
            · rfl
            · exfalso; rw [toRat_of_isZero hc] at tr
              have hpos_t := natCast_pos' (Nat.pow_pos (by decide : 0 < 10) (n := k'))
              rw [← tr] at hpos_t; exact absurd hpos_t (by decide +kernel)
          rw [div_of_finite hf tf htz, tr, ite_eq_right (Rat.ne_of_gt (rat_div_pos hu_pos (natCast_pos' (Nat.pow_pos (by decide)))))]
          apply hbelow10_of_gap
          · have h1 : (1 : Rat) ≤ u.toRat / ((10 ^ k' : Nat) : Rat) := by
              rw [← hpow_k]; have := (hkc_f (hk_m1 hm1).1).2.2
              rw [rat_le_div_iff (pow10Q_pos k)]; simpa using this
            have hp : pw (-1022) ≤ 1 := by decide +kernel
            exact Rat.le_trans hp h1
          · rw [← hpow_k, rat_div_le_iff (pow10Q_pos k)]
            calc u.toRat ≤ pow10Q (k + 1) * (1 - pw (-53)) := hubd
              _ = 10 * (1 - pw (-53)) * pow10Q k := by
                rw [pow10Q_succ, Rat.mul_assoc, Rat.mul_comm (pow10Q k), ← Rat.mul_assoc])
        (fun hkf => by
          obtain ⟨_, hk22, hge⟩ := hkc_f hkf
          rw [hds_exact_22 (by omega)]; clear hfold
          obtain ⟨tf, tr⟩ := tens_exact k' (by omega)
          have htz : (tens k').isZero = false := by
            cases hc : (tens k').isZero
            · rfl
            · exfalso; rw [toRat_of_isZero hc] at tr
              have hpos_t := natCast_pos' (Nat.pow_pos (by decide : 0 < 10) (n := k'))
              rw [← tr] at hpos_t; exact absurd hpos_t (by decide +kernel)
          rw [div_of_finite hf tf htz, tr, ite_eq_right (Rat.ne_of_gt (rat_div_pos hu_pos (natCast_pos' (Nat.pow_pos (by decide)))))]
          apply h1_le_of_ge1
          · rw [← hpow_k, rat_le_div_iff (pow10Q_pos k)]; simpa using hge
          · rw [← hpow_k]; exact rat_lt_of_lt_of_le hq_lt10 (by decide +kernel))
  · by_cases hk0 : k = 0
    · subst hk0
      simp only [show ¬ (0 : Int) < 0 by decide, ↓reduceIte, show ((0 : Int) != 0) = false by decide, Bool.false_eq_true]
      rw [pow10Q_zero] at hu_lo hkc_f ⊢
      rw [show (0 : Int) + 1 = 1 from rfl, pow10Q_one] at hu_hi hk_eq hk_m1
      have hdiv1 : u.toRat / 1 = u.toRat := by
        rw [Rat.div_def, Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1), Rat.mul_one]
      have h0_le : (0 : Rat) ≤ ((2 * 2 - 1 : Nat) : Rat) := by decide +kernel
      obtain ⟨hbud_l, hbud_h⟩ := relax_rel_bounds h0_le hu_pos
        (by rw [h1m0, Rat.one_mul]; exact Rat.le_refl)
        (by rw [h1p0, Rat.one_mul]; exact Rat.le_refl)
      exact hfinish_range u 2 hf hs (by decide) (by decide)
        (by rw [pow10Q_zero, hdiv1]; exact hbud_l)
        (by rw [pow10Q_zero, hdiv1]; exact hbud_h)
        (fun _ => hu_hi) (fun hkf => (hkc_f hkf).2.2)
    · have hk_neg : k < 0 := by omega
      have hne0 : (k != 0) = true := by simp [hk0]
      simp only [show ¬ (0 : Int) < k by omega, ↓reduceIte, hne0]
      let j1 := (-k).toNat
      have hj1_bd : 1 ≤ j1 ∧ j1 ≤ 324 := by omega
      have hpow_neg : u.toRat / pow10Q k = u.toRat * ((10 ^ j1 : Nat) : Rat) := by
        rw [show k = -(j1 : Int) by omega, pow10Q_neg_natCast, Rat.div_def, Rat.inv_inv]
      have hsplit_j : j1 = (j1 &&& 0xf) + 16 * (j1 / 16) := by
        rw [show (0xf : Nat) = 2 ^ 4 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]; omega
      have hr_le15 : j1 &&& 0xf ≤ 15 := by
        rw [show (0xf : Nat) = 2 ^ 4 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]; omega
      obtain ⟨trf, _, trr⟩ := h10_lt (j1 &&& 0xf) hr_le15
      let u1 := F64.mul u (tens (j1 &&& 0xf))
      let B := u.toRat * ((10 ^ (j1 &&& 0xf) : Nat) : Rat)
      have hB_eq_pos : 0 < B := Rat.mul_pos hu_pos (natCast_pos' (Nat.pow_pos (by decide)))
      have hB_lo_tiny : pw (-1074) ≤ B := by
        have h10ge : (1 : Rat) ≤ ((10 ^ (j1 &&& 0xf) : Nat) : Rat) := by exact_mod_cast Nat.one_le_pow _ 10 (by decide)
        have htiny : pw (-1074) ≤ u.toRat := by
          rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
          have hm : (1 : Rat) ≤ (u.mant : Rat) := by exact_mod_cast mant_pos_of_not_zero hz
          calc pw (-1074) = 1 * pw (-1074) := (Rat.one_mul _).symm
            _ ≤ (u.mant : Rat) * pw (-1074) := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt (pw_pos _))
            _ ≤ (u.mant : Rat) * pw u.lsbExp := Rat.mul_le_mul_of_nonneg_left (pw_le (lsbExp_ge u)) Rat.natCast_nonneg
        have h1 := Rat.mul_le_mul_of_nonneg_left h10ge (Rat.le_of_lt hu_pos); rw [Rat.mul_one] at h1; exact Rat.le_trans htiny h1
      have hB_full : B * ((10 ^ (16 * (j1 / 16)) : Nat) : Rat) = u.toRat / pow10Q k := by
        dsimp only [B]; rw [hpow_neg, Rat.mul_assoc, ← Rat.natCast_mul, ← Nat.pow_add, ← hsplit_j]
      have hu1_spec : u1.isFinite = true ∧ u1.sign = false ∧
          (1 - 1 * pw (-53)) * B ≤ u1.toRat ∧ u1.toRat ≤ (1 + 1 * pw (-53)) * B := by
        by_cases hsub : B < pw (-1022)
        · obtain ⟨hf', hs', hr'⟩ := mul_tens_exact_of_subnormal hf hs hr_le15 hsub
          obtain ⟨hl', hh'⟩ := relax_rel_bounds (by decide +kernel : (0 : Rat) ≤ 1) hB_eq_pos
            (by rw [h1m0, Rat.one_mul]; exact Rat.le_refl)
            (by rw [h1p0, Rat.one_mul]; exact Rat.le_refl)
          exact ⟨hf', hs', by rw [hr']; exact hl', by rw [hr']; exact hh'⟩
        · have hB_hi : B ≤ ((10 ^ 255 : Nat) : Rat) := by
            have hult1 : u.toRat < 1 := by
              have := pow10Q_le (a := k + 1) (b := 0) (by omega); rw [pow10Q_zero] at this; exact rat_lt_of_lt_of_le hu_hi this
            have h10 : ((10 ^ (j1 &&& 0xf) : Nat) : Rat) ≤ ((10 ^ 255 : Nat) : Rat) := by
              exact_mod_cast Nat.pow_le_pow_right (by decide) (by omega)
            have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hult1) (Rat.natCast_nonneg (a := 10 ^ (j1 &&& 0xf))); rw [Rat.one_mul] at h1; exact Rat.le_trans h1 h10
          have hlim_c : ((10 ^ 255 : Nat) : Rat) < overflowLimit := by decide +kernel
          have hB_lim : B < overflowLimit := hle_lt hB_hi hlim_c
          obtain ⟨hf', hs', hl', hh'⟩ := ofRat_rel_pos (q := B) (Rat.not_lt.1 hsub) hB_lim
          have hpne : u.toRat * (tens (j1 &&& 0xf)).toRat ≠ 0 := by rw [trr]; exact Rat.ne_of_gt hB_eq_pos
          dsimp only [u1]
          rw [mul_of_finite hf trf, ite_eq_right hpne, trr]
          exact ⟨hf', hs', by rw [Rat.one_mul]; exact hl', by rw [Rat.one_mul]; exact hh'⟩
      have hres := bigtens_fold_mul_spec (j1 / 16) (by omega) u1 B 1 2 hu1_spec.1 hu1_spec.2.1
        hB_lo_tiny (by decide) (by decide) hu1_spec.2.2.1 hu1_spec.2.2.2
        (by rw [hB_full, hpow_neg]
            have hlt10' : u.toRat * ((10 ^ j1 : Nat) : Rat) < 10 := by
              rw [← hpow_neg, Rat.div_lt_iff (pow10Q_pos k)]; simpa [pow10Q_succ] using hu_hi
            have h10p : (10 : Rat) < pw 1000 := by decide +kernel
            exact rat_lt_of_lt_of_le hlt10' (Rat.le_of_lt h10p))
      dsimp only at hres
      rw [hB_full] at hres
      generalize hfold : (List.range 5).foldl (fun (st : F64 × Nat) i =>
        if ((j1 / 16) / 2 ^ i) &&& 1 != 0 then (F64.mul st.1 (bigtens i), st.2 + 1) else st)
        (u1, 2) = uPair at hres ⊢
      obtain ⟨rf, rs, rie_lo, rie_hi, rlo, rhi⟩ := hres
      have hbudget : 1 + ((uPair.2 - 2 : Nat) : Rat) * (33 / 16) ≤ ((2 * uPair.2 - 1 : Nat) : Rat) := by
        have hbr : ((uPair.2 - 2 : Nat) : Rat) ≤ 5 := by exact_mod_cast (by omega : uPair.2 - 2 ≤ 5)
        have hdr : ((2 * uPair.2 - 1 : Nat) : Rat) = 3 + 2 * ((uPair.2 - 2 : Nat) : Rat) := by
          exact_mod_cast (by omega : 2 * uPair.2 - 1 = 3 + 2 * (uPair.2 - 2))
        rw [hdr]
        have hmul_b : ((uPair.2 - 2 : Nat) : Rat) * (1 / 16) ≤ 5 * (1 / 16) :=
          Rat.mul_le_mul_of_nonneg_right hbr (by decide +kernel)
        have hlhs : 1 + ((uPair.2 - 2 : Nat) : Rat) * (33 / 16) =
            1 + 2 * ((uPair.2 - 2 : Nat) : Rat) + ((uPair.2 - 2 : Nat) : Rat) * (1 / 16) := by
          rw [show (33 / 16 : Rat) = 2 + 1 / 16 by decide +kernel, Rat.mul_add, Rat.mul_comm _ 2, Rat.add_assoc]
        rw [hlhs]
        calc 1 + 2 * ((uPair.2 - 2 : Nat) : Rat) + ((uPair.2 - 2 : Nat) : Rat) * (1 / 16)
            ≤ 1 + 2 * ((uPair.2 - 2 : Nat) : Rat) + 5 * (1 / 16) := Rat.add_le_add_left.2 hmul_b
          _ = 21 / 16 + 2 * ((uPair.2 - 2 : Nat) : Rat) := by
              rw [show (1 : Rat) + 2 * ((uPair.2 - 2 : Nat) : Rat) + 5 * (1 / 16) =
                ((1 : Rat) + 5 * (1 / 16)) + 2 * ((uPair.2 - 2 : Nat) : Rat) by
                  simp [Rat.add_assoc, Rat.add_comm, Rat.add_left_comm],
                show (1 : Rat) + 5 * (1 / 16) = 21 / 16 by decide +kernel]
          _ ≤ 3 + 2 * ((uPair.2 - 2 : Nat) : Rat) := Rat.add_le_add_right.2 (by decide +kernel)
      obtain ⟨hbud_l, hbud_h⟩ := relax_rel_bounds hbudget (rat_div_pos hu_pos (pow10Q_pos k)) rlo rhi
      exact hfinish_range uPair.1 uPair.2 rf rs rie_lo rie_hi hbud_l hbud_h
        (fun hm1 => by
          obtain ⟨_, hk_m1_lo, _, hubd⟩ := hk_m1 hm1
          have hkm1 : k = -1 := by omega
          have hj1_1 : j1 = 1 := by omega
          have hup_eq : uPair.1 = F64.mul u (tens 1) := by
            have := congrArg Prod.fst hfold
            rw [← this]; simp [u1, hj1_1, List.range, List.range.loop]
          rw [hup_eq]; clear hfold
          obtain ⟨t1f, t1r⟩ := tens_exact 1 (by decide)
          have hmul_eq : F64.mul u (tens 1) = ofRat (u.toRat * 10) := by
            rw [mul_of_finite hf t1f, t1r, show ((10 ^ 1 : Nat) : Rat) = 10 by decide,
              ite_eq_right (Rat.ne_of_gt (Rat.mul_pos hu_pos (by decide)))]
          rw [hmul_eq]
          apply hbelow10_of_gap
          · rw [hkm1, show (-1 : Int) = -((1 : Nat) : Int) from rfl, pow10Q_neg_natCast] at hu_lo
            have hge14 : (1 / 4 : Rat) ≤ u.toRat * 10 := by
              have h1 := Rat.mul_le_mul_of_nonneg_right hu_lo (by decide +kernel : (0 : Rat) ≤ 10)
              rw [show ((10 ^ 1 : Nat) : Rat) = 10 by decide +kernel,
                Rat.mul_assoc, Rat.mul_comm (1 / 4 : Rat) 10, ← Rat.mul_assoc,
                Rat.inv_mul_cancel 10 (by decide +kernel), Rat.one_mul] at h1
              exact h1
            have hp : pw (-1022) ≤ 1 / 4 := by decide +kernel
            exact Rat.le_trans hp hge14
          · rw [hkm1, show (-1 : Int) + 1 = 0 by omega, pow10Q_zero, Rat.one_mul] at hubd
            have h1 := Rat.mul_le_mul_of_nonneg_right hubd (by decide +kernel : (0 : Rat) ≤ 10)
            rwa [Rat.mul_comm (1 - pw (-53)) 10] at h1)
        (fun hkf => by
          obtain ⟨hk_m1_lo, _, hge⟩ := hkc_f hkf
          have hkm1 : k = -1 := by omega
          have hj1_1 : j1 = 1 := by omega
          have hup_eq : uPair.1 = F64.mul u (tens 1) := by
            have := congrArg Prod.fst hfold
            rw [← this]; simp [u1, hj1_1, List.range, List.range.loop]
          rw [hup_eq]; clear hfold
          obtain ⟨t1f, t1r⟩ := tens_exact 1 (by decide)
          have hmul_eq : F64.mul u (tens 1) = ofRat (u.toRat * 10) := by
            rw [mul_of_finite hf t1f, t1r, show ((10 ^ 1 : Nat) : Rat) = 10 by decide,
              ite_eq_right (Rat.ne_of_gt (Rat.mul_pos hu_pos (by decide)))]
          rw [hmul_eq]
          apply h1_le_of_ge1
          · rw [hkm1, show (-1 : Int) = -((1 : Nat) : Int) from rfl, pow10Q_neg_natCast] at hge
            have h1 := Rat.mul_le_mul_of_nonneg_right hge (by decide +kernel : (0 : Rat) ≤ 10)
            rwa [show ((10 ^ 1 : Nat) : Rat) = 10 by decide +kernel,
              Rat.inv_mul_cancel 10 (by decide +kernel)] at h1
          · rw [hkm1, show (-1 : Int) + 1 = 0 by omega, pow10Q_zero] at hu_hi
            have h1 := Rat.mul_lt_mul_of_pos_right hu_hi (by decide +kernel : (0 : Rat) < 10)
            rw [Rat.one_mul] at h1
            exact rat_lt_of_lt_of_le h1 (by decide +kernel))

end PyLean.Binary64
