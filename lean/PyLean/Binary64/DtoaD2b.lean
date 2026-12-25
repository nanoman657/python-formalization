import PyLean.Binary64.DtoaArith

/-!
`d2b_normal`, `dtoa_d2_i1_spec` (normal and subnormal), and `dtoaBig_fixed_setup`
for `_Py_dg_dtoa`.
-/

namespace PyLean.Binary64

open F64 Bigint

theorem d2b_normal {x : F64} (hf : x.isFinite = true) (hs : x.sign = false) (hz : x.isZero = false) :
    let r := d2b x
    Normal r.1 ∧ r.1.val ≠ 0 ∧ -1074 ≤ r.2.1 ∧ r.2.1 ≤ 1023 ∧ 1 ≤ r.2.2 ∧ r.2.2 ≤ 53 := by
  obtain ⟨heq, _, hlo, _⟩ := d2bSpec_proven x hf hs hz
  have hx_lt := x.isLt
  have hfl := frac_lt x
  have hb_lt := bexp_lt x
  have hfin_be := (isFinite_eq x).1 hf
  obtain ⟨hw0, hw1, hfh⟩ := word_parts x
  simp only [hs, Bool.false_eq_true, ↓reduceIte] at hw0
  have hz0 := frac_word x
  have hde : (word0 x &&& 0x7fffffff) / 2 ^ Exp_shift = x.bexp := by
    have hlt31 : word0 x < 2 ^ 31 := by omega
    have hm : (0x7fffffff : Nat) = 2 ^ 31 - 1 := by decide
    rw [hm, Nat.and_two_pow_sub_one_eq_mod, Nat.mod_eq_of_lt hlt31]; unfold Exp_shift; omega
  have hval_ne : (d2b x).1.val ≠ 0 := by
    have : 0 < 2 ^ ((d2b x).2.2 - 1) := Nat.two_pow_pos _
    omega
  have hz_lt : (if x.bexp != 0 then (x.frac / 2 ^ 32) ||| Exp_msk1 else x.frac / 2 ^ 32) < 2 ^ 21 := by
    by_cases hbe0 : x.bexp = 0
    · simp only [hbe0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]; omega
    · simp only [show (x.bexp != 0) = true by simp [hbe0], ↓reduceIte]
      have hor := Nat.two_pow_add_eq_or_of_lt (i := 20) hfh 1
      rw [Nat.or_comm]
      have e : (Exp_msk1 : Nat) = 2 ^ 20 * 1 := rfl
      rw [e, ← hor]; omega
  have hnorm : Normal (d2b x).1 := by
    unfold d2b
    simp only [hde, hz0, hw1]
    by_cases hy : x.frac % 2 ^ 32 = 0
    · simp only [hy, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      let z := if x.bexp != 0 then (x.frac / 2 ^ 32) ||| Exp_msk1 else x.frac / 2 ^ 32
      generalize hlo' : lo0bits z = p
      obtain ⟨k, z'⟩ := p
      have hznz : 0 < z := by
        refine Nat.pos_of_ne_zero fun hc => ?_
        have hx0 : x.bexp = 0 ∧ x.frac = 0 := by
          dsimp [z] at hc
          by_cases hbe0 : x.bexp = 0
          · simp only [hbe0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte] at hc
            exact ⟨hbe0, by omega⟩
          · simp only [show (x.bexp != 0) = true by simp [hbe0], ↓reduceIte] at hc
            have hor := Nat.two_pow_add_eq_or_of_lt (i := 20) hfh 1
            rw [Nat.or_comm] at hc
            have e : (Exp_msk1 : Nat) = 2 ^ 20 * 1 := rfl
            rw [e, ← hor] at hc; omega
        rw [(isZero_eq x).2 hx0] at hz; cases hz
      have hlo_spec := lo0bitsSpec_proven.2 z hznz (Nat.lt_trans hz_lt (by decide : 2 ^ 21 < 2 ^ 32))
      rw [hlo'] at hlo_spec
      have hfst : (if (x.bexp != 0) = true then (({ x := [z'] } : Bigint), (x.bexp : Int) - Bias - (P - 1) + (k + 32 : Nat), P - (k + 32))
          else (({ x := [z'] } : Bigint), (x.bexp : Int) - Bias - (P - 1) + 1 + (k + 32 : Nat), 32 * [z'].length - hi0bits ([z'].getLastD 0))).1 = { x := [z'] } := by
        split <;> rfl
      rw [hfst]
      refine ⟨fun d hd => ?_, by simp, Or.inl rfl⟩
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hd; rw [hd]
      have : z' ≤ z' * 2 ^ k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos k)
      have hmul : z' * 2 ^ k = z := hlo_spec.1
      have hzl : z < 2 ^ 21 := hz_lt
      omega
    · have hy_pos : 0 < x.frac % 2 ^ 32 := Nat.pos_of_ne_zero hy
      have hy_ne : (x.frac % 2 ^ 32 != 0) = true := by simp [hy]
      simp only [hy_ne, ↓reduceIte]
      let z := if x.bexp != 0 then (x.frac / 2 ^ 32) ||| Exp_msk1 else x.frac / 2 ^ 32
      generalize hlo' : lo0bits (x.frac % 2 ^ 32) = p
      obtain ⟨k, y'⟩ := p
      have hlo_spec := lo0bitsSpec_proven.2 (x.frac % 2 ^ 32) hy_pos (Nat.mod_lt _ (by decide))
      rw [hlo'] at hlo_spec
      have hmul : y' * 2 ^ k = x.frac % 2 ^ 32 := hlo_spec.1
      have hk_lt : k < 32 := hlo_spec.2.2
      have hy'_lt : y' < 2 ^ 32 := by
        have : y' ≤ y' * 2 ^ k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos k)
        omega
      have hfst : ∀ {α β : Type} (c : Bool) (b : Bigint) (a1 a2 : α) (b1 b2 : β),
          (if c = true then (b, a1, b1) else (b, a2, b2)).1 = b := by
        intro _ _ c _ _ _ _ _; cases c <;> rfl
      by_cases hk0 : k = 0
      · simp only [hk0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
        rw [hfst]
        by_cases hzn : z = 0
        · simp only [show (if (x.bexp != 0) = true then x.frac / 2 ^ 32 ||| Exp_msk1 else x.frac / 2 ^ 32) = z from rfl,
            hzn, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
          refine ⟨fun d hd => ?_, by simp, Or.inl rfl⟩
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hd; subst hd; exact hy'_lt
        · simp only [show (if (x.bexp != 0) = true then x.frac / 2 ^ 32 ||| Exp_msk1 else x.frac / 2 ^ 32) = z from rfl,
            show (z != 0) = true by simp [hzn], ↓reduceIte]
          refine ⟨fun d hd => ?_, by simp, Or.inr ?_⟩
          · simp only [List.mem_cons, List.not_mem_nil, or_false] at hd
            rcases hd with rfl | rfl
            · exact hy'_lt
            · exact Nat.lt_trans hz_lt (by decide : 2 ^ 21 < 2 ^ 32)
          · show z ≠ 0; exact hzn
      · simp only [show (k != 0) = true by simp [hk0], ↓reduceIte]
        rw [hfst]
        have hx0_lt : y' ||| shl32 z (32 - k) < 2 ^ 32 := by
          have hsh : shl32 z (32 - k) < 2 ^ 32 := Nat.mod_lt _ (by decide)
          apply Nat.or_lt_two_pow _ hsh
          have hy'_bd : y' < 2 ^ (32 - k) := by
            have hp : 2 ^ (32 - k) * 2 ^ k = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
            have hlt : y' * 2 ^ k < 2 ^ (32 - k) * 2 ^ k := by rw [hp, hmul]; exact Nat.mod_lt _ (by decide)
            exact Nat.lt_of_mul_lt_mul_right hlt
          exact Nat.lt_of_lt_of_le hy'_bd (Nat.pow_le_pow_right (by decide) (by omega))
        by_cases hz' : z / 2 ^ k = 0
        · simp only [show (if (x.bexp != 0) = true then x.frac / 2 ^ 32 ||| Exp_msk1 else x.frac / 2 ^ 32) = z from rfl,
            hz', bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
          refine ⟨fun d hd => ?_, by simp, Or.inl rfl⟩
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hd; subst hd; exact hx0_lt
        · simp only [show (if (x.bexp != 0) = true then x.frac / 2 ^ 32 ||| Exp_msk1 else x.frac / 2 ^ 32) = z from rfl,
            show (z / 2 ^ k != 0) = true by simp [hz'], ↓reduceIte]
          refine ⟨fun d hd => ?_, by simp, Or.inr ?_⟩
          · simp only [List.mem_cons, List.not_mem_nil, or_false] at hd
            rcases hd with rfl | rfl
            · exact hx0_lt
            · exact Nat.lt_of_le_of_lt (Nat.div_le_self _ _) (Nat.lt_trans hz_lt (by decide : 2 ^ 21 < 2 ^ 32))
          · show z / 2 ^ k ≠ 0; exact hz'
  have hbe_bounds : -1074 ≤ (d2b x).2.1 ∧ (d2b x).2.1 ≤ 1023 ∧
      1 ≤ (d2b x).2.2 ∧ (d2b x).2.2 ≤ 53 := by
    unfold d2b
    simp only [hde, hz0, hw1]
    by_cases hy : x.frac % 2 ^ 32 = 0
    · simp only [hy, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      let z := if x.bexp != 0 then (x.frac / 2 ^ 32) ||| Exp_msk1 else x.frac / 2 ^ 32
      generalize hlo' : lo0bits z = p
      obtain ⟨k, z'⟩ := p
      have hznz : 0 < z := by
        refine Nat.pos_of_ne_zero fun hc => ?_
        have hx0 : x.bexp = 0 ∧ x.frac = 0 := by
          dsimp [z] at hc
          by_cases hbe0 : x.bexp = 0
          · simp only [hbe0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte] at hc
            exact ⟨hbe0, by omega⟩
          · simp only [show (x.bexp != 0) = true by simp [hbe0], ↓reduceIte] at hc
            have hor := Nat.two_pow_add_eq_or_of_lt (i := 20) hfh 1
            rw [Nat.or_comm] at hc
            have e : (Exp_msk1 : Nat) = 2 ^ 20 * 1 := rfl
            rw [e, ← hor] at hc; omega
        rw [(isZero_eq x).2 hx0] at hz; cases hz
      have hlo_spec := lo0bitsSpec_proven.2 z hznz (Nat.lt_trans hz_lt (by decide : 2 ^ 21 < 2 ^ 32))
      rw [hlo'] at hlo_spec
      have hmul : z' * 2 ^ k = z := hlo_spec.1
      have hodd' : z' % 2 = 1 := hlo_spec.2.1
      have hz'_pos : 0 < z' := by omega
      have hk_lt21 : k < 21 := by
        refine Classical.byContradiction fun hc => ?_
        have h1 : 2 ^ 21 ≤ z' * 2 ^ k :=
          Nat.le_trans (Nat.pow_le_pow_right (by decide) (by omega : 21 ≤ k))
            (by simpa [Nat.one_mul] using Nat.mul_le_mul_right (2 ^ k) hz'_pos)
        have hzl : z < 2 ^ 21 := hz_lt
        omega
      have hz'_lt : z' < 2 ^ 32 := by
        have : z' ≤ z' * 2 ^ k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos k)
        rw [hmul] at this
        have hzl : z < 2 ^ 21 := hz_lt
        exact Nat.lt_trans (Nat.lt_of_le_of_lt this hzl) (by decide : 2 ^ 21 < 2 ^ 32)
      by_cases hbe0 : x.bexp = 0
      · have hhi_b := hi0bitsSpec_proven.2 z' hz'_pos hz'_lt
        have htop_ge : 12 ≤ hi0bits z' := by
          refine Classical.byContradiction fun hc => ?_
          have hz'_lt20 : z' < 2 ^ 20 := by
            have : z' ≤ z' * 2 ^ k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos k)
            have hze : z = x.frac / 2 ^ 32 := by simp [z, hbe0]
            omega
          have h1 : 2 ^ 31 < 2 ^ 20 * 2 ^ hi0bits z' :=
            Nat.lt_of_le_of_lt hhi_b.2.1 (Nat.mul_lt_mul_of_pos_right hz'_lt20 (Nat.two_pow_pos _))
          rw [← Nat.pow_add] at h1
          have h2 : 2 ^ (20 + hi0bits z') ≤ 2 ^ 31 := Nat.pow_le_pow_right (by decide) (by omega)
          omega
        simp only [hbe0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, Bias, P,
          List.length_cons, List.length_nil, List.getLastD_cons, List.getLastD_nil]
        exact ⟨by omega, by omega, by omega, by omega⟩
      · have hbe1 : 1 ≤ x.bexp := by omega
        have hbe2 : x.bexp ≤ 2046 := by omega
        simp only [show (x.bexp != 0) = true by simp [hbe0], ↓reduceIte, Bias, P]
        exact ⟨by omega, by omega, by omega, by omega⟩
    · have hy_pos : 0 < x.frac % 2 ^ 32 := Nat.pos_of_ne_zero hy
      have hy_ne : (x.frac % 2 ^ 32 != 0) = true := by simp [hy]
      simp only [hy_ne, ↓reduceIte]
      let z := if x.bexp != 0 then (x.frac / 2 ^ 32) ||| Exp_msk1 else x.frac / 2 ^ 32
      generalize hlo' : lo0bits (x.frac % 2 ^ 32) = p
      obtain ⟨k, y'⟩ := p
      have hlo_spec := lo0bitsSpec_proven.2 (x.frac % 2 ^ 32) hy_pos (Nat.mod_lt _ (by decide))
      rw [hlo'] at hlo_spec
      have hmul : y' * 2 ^ k = x.frac % 2 ^ 32 := hlo_spec.1
      have hodd' : y' % 2 = 1 := hlo_spec.2.1
      have hk_lt : k < 32 := hlo_spec.2.2
      have hy'_pos : 0 < y' := by omega
      have hy'_lt : y' < 2 ^ 32 := by
        have : y' ≤ y' * 2 ^ k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos k)
        omega
      by_cases hbe0 : x.bexp = 0
      · have hze : z = x.frac / 2 ^ 32 := by simp [z, hbe0]
        simp only [hbe0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, Bias, P]
        by_cases hk0 : k = 0
        · simp only [hk0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
          by_cases hzn : x.frac / 2 ^ 32 = 0
          · simp only [hzn, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte,
              List.length_cons, List.length_nil, List.getLastD_cons, List.getLastD_nil]
            have hhi_b := hi0bitsSpec_proven.2 y' hy'_pos hy'_lt
            exact ⟨by omega, by omega, by omega, by omega⟩
          · simp only [show (x.frac / 2 ^ 32 != 0) = true by simp [hzn], ↓reduceIte,
              List.length_cons, List.length_nil, List.getLastD_cons, List.getLastD_nil]
            have hz_pos : 0 < x.frac / 2 ^ 32 := Nat.pos_of_ne_zero hzn
            have hz_lt32 : x.frac / 2 ^ 32 < 2 ^ 32 := by omega
            have hhi_b := hi0bitsSpec_proven.2 (x.frac / 2 ^ 32) hz_pos hz_lt32
            have htop_ge : 12 ≤ hi0bits (x.frac / 2 ^ 32) := by
              refine Classical.byContradiction fun hc => ?_
              have h1 : 2 ^ 31 < 2 ^ 20 * 2 ^ hi0bits (x.frac / 2 ^ 32) :=
                Nat.lt_of_le_of_lt hhi_b.2.1 (Nat.mul_lt_mul_of_pos_right hfh (Nat.two_pow_pos _))
              rw [← Nat.pow_add] at h1
              have h2 : 2 ^ (20 + hi0bits (x.frac / 2 ^ 32)) ≤ 2 ^ 31 := Nat.pow_le_pow_right (by decide) (by omega)
              omega
            exact ⟨by omega, by omega, by omega, by omega⟩
        · simp only [show (k != 0) = true by simp [hk0], ↓reduceIte]
          by_cases hz' : (x.frac / 2 ^ 32) / 2 ^ k = 0
          · simp only [hz', bne_self_eq_false, Bool.false_eq_true, ↓reduceIte,
              List.length_cons, List.length_nil, List.getLastD_cons, List.getLastD_nil]
            have hx0_lt : y' ||| shl32 (x.frac / 2 ^ 32) (32 - k) < 2 ^ 32 := by
              have hsh : shl32 (x.frac / 2 ^ 32) (32 - k) < 2 ^ 32 := Nat.mod_lt _ (by decide)
              apply Nat.or_lt_two_pow _ hsh
              have hy'_bd : y' < 2 ^ (32 - k) := by
                have hp : 2 ^ (32 - k) * 2 ^ k = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
                exact Nat.lt_of_mul_lt_mul_right (a := 2 ^ k) (by rw [hp, hmul]; exact Nat.mod_lt _ (by decide))
              exact Nat.lt_of_lt_of_le hy'_bd (Nat.pow_le_pow_right (by decide) (by omega))
            have hx0_pos : 0 < y' ||| shl32 (x.frac / 2 ^ 32) (32 - k) := by
              refine Nat.pos_of_ne_zero fun hc => ?_
              have : y' = 0 := (Nat.or_eq_zero_iff.1 hc).1
              omega
            have hhi_b := hi0bitsSpec_proven.2 _ hx0_pos hx0_lt
            exact ⟨by omega, by omega, by omega, by omega⟩
          · simp only [show ((x.frac / 2 ^ 32) / 2 ^ k != 0) = true by simp [hz'], ↓reduceIte,
              List.length_cons, List.length_nil, List.getLastD_cons, List.getLastD_nil]
            have hz'_pos : 0 < (x.frac / 2 ^ 32) / 2 ^ k := Nat.pos_of_ne_zero hz'
            have hk20 : k < 20 := by
              refine Classical.byContradiction fun hc => ?_
              have h1 : 2 ^ 20 ≤ 2 ^ k := Nat.pow_le_pow_right (by decide) (by omega)
              exact hz' (Nat.div_eq_of_lt (by omega))
            have hz'_bd : (x.frac / 2 ^ 32) / 2 ^ k < 2 ^ (20 - k) := by
              rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos k), ← Nat.pow_add, show 20 - k + k = 20 by omega]
              exact hfh
            have hz'_lt32 : (x.frac / 2 ^ 32) / 2 ^ k < 2 ^ 32 :=
              Nat.lt_of_lt_of_le hz'_bd (Nat.pow_le_pow_right (by decide) (by omega))
            have hhi_b := hi0bitsSpec_proven.2 ((x.frac / 2 ^ 32) / 2 ^ k) hz'_pos hz'_lt32
            have htop_ge : 12 + k ≤ hi0bits ((x.frac / 2 ^ 32) / 2 ^ k) := by
              refine Classical.byContradiction fun hc => ?_
              have h1 : 2 ^ 31 < 2 ^ (20 - k) * 2 ^ hi0bits ((x.frac / 2 ^ 32) / 2 ^ k) :=
                Nat.lt_of_le_of_lt hhi_b.2.1 (Nat.mul_lt_mul_of_pos_right hz'_bd (Nat.two_pow_pos _))
              rw [← Nat.pow_add] at h1
              have h2 : 2 ^ (20 - k + hi0bits ((x.frac / 2 ^ 32) / 2 ^ k)) ≤ 2 ^ 31 :=
                Nat.pow_le_pow_right (by decide) (by omega)
              omega
            exact ⟨by omega, by omega, by omega, by omega⟩
      · have hbe1 : 1 ≤ x.bexp := by omega
        have hbe2 : x.bexp ≤ 2046 := by omega
        simp only [show (x.bexp != 0) = true by simp [hbe0], ↓reduceIte, Bias, P]
        by_cases hk0 : k = 0
        · simp only [hk0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
          exact ⟨by omega, by omega, by omega, by omega⟩
        · simp only [show (k != 0) = true by simp [hk0], ↓reduceIte]
          exact ⟨by omega, by omega, by omega, by omega⟩
  exact ⟨hnorm, hval_ne, hbe_bounds⟩

/-- Specification of the `(d2', i1, denorm)` exponent/mantissa extraction in `_Py_dg_dtoa`
for EVERY positive finite nonzero `u : F64` (both normal and subnormal). -/
theorem dtoa_d2_i1_spec {u : F64} (hf : u.isFinite = true) (hs : u.sign = false)
    (hz : u.isZero = false) :
    let (_, be, bbits) := d2b u
    let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
    let (d2', i1, _) : F64 × Int × Bool :=
      if i0 != 0 then
        (mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u), (i0 : Int) - Bias, false)
      else
        let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
        let x : Nat :=
          if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
          else shl32 (word1 u) (32 - i).toNat
        let d := F64.ofInt x
        (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1), i - ((Bias : Int) + (P - 1) - 1 + 1), true)
    d2'.isFinite = true ∧ d2'.sign = false ∧ 1 ≤ d2'.toRat ∧ d2'.toRat < 2 ∧
      -1074 ≤ i1 ∧ i1 ≤ 1023 ∧ i1 = (bbits : Int) + be - 1 ∧
      pw i1 ≤ u.toRat ∧ u.toRat < pw (i1 + 1) ∧
      d2'.toRat ≤ u.toRat / pw i1 ∧ u.toRat / pw i1 < d2'.toRat + pw (-31) := by
  have hd2b_s := d2bSpec_proven u hf hs hz
  have hd2b_n := d2b_normal hf hs hz
  generalize hd2b : d2b u = b_res
  obtain ⟨b0, be, bbits⟩ := b_res
  rw [hd2b] at hd2b_s hd2b_n
  obtain ⟨hval, _, hblo, hbhi⟩ := hd2b_s
  obtain ⟨_, _, hbe_lo, hbe_hi, hbb_lo, hbb_hi⟩ := hd2b_n
  dsimp only at hval hblo hbhi hbe_lo hbe_hi hbb_lo hbb_hi ⊢
  obtain ⟨hw0, hw1, hfh⟩ := word_parts u
  simp only [hs, Bool.false_eq_true, ↓reduceIte] at hw0
  have hb_lt := bexp_lt u
  have hfl := frac_lt u
  have hfin_be := (isFinite_eq u).1 hf
  have hi0_eq : (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20) = u.bexp := by
    have hq : word0 u / 2 ^ 20 = u.bexp := by omega
    rw [hq, show Exp_mask / 2 ^ 20 = 2 ^ 11 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
    exact Nat.mod_eq_of_lt hb_lt
  have hpw_or : ∀ (a k b : Nat), a < 2 ^ k → a ||| (b * 2 ^ k) = b * 2 ^ k + a := by
    intro a k b ha
    have := Nat.two_pow_add_eq_or_of_lt (i := k) ha b
    rw [Nat.or_comm, Nat.mul_comm b]; exact this.symm
  have hbe_i1 : pw ((bbits : Int) + be - 1) ≤ u.toRat ∧ u.toRat < pw ((bbits : Int) + be) := by
    have h1 : pw ((bbits - 1 : Nat) : Int) ≤ (b0.val : Rat) := by
      rw [pw_natCast]; exact Rat.natCast_le_natCast.2 hblo
    have h2 : (b0.val : Rat) < pw ((bbits : Nat) : Int) := by
      rw [pw_natCast]; exact Rat.natCast_lt_natCast.2 hbhi
    have he1 : ((bbits - 1 : Nat) : Int) + be = (bbits : Int) + be - 1 := by omega
    refine ⟨?_, ?_⟩
    · rw [← hval, ← he1, pw_add]
      exact Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos _))
    · rw [← hval, pw_add]
      exact Rat.mul_lt_mul_of_pos_right h2 (pw_pos _)
  simp only [hi0_eq]
  by_cases hbe0 : u.bexp = 0
  · simp only [hbe0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    have hm_eq : u.mant = u.frac := by unfold F64.mant; simp [hbe0]
    have hlsb_eq : u.lsbExp = -1074 := by unfold F64.lsbExp; rw [hbe0]; rfl
    have hu_pos : 0 < u.frac := by
      have := mant_pos_of_not_zero hz; omega
    have hu_eq : u.toRat = (u.frac : Rat) * pw (-1074) := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hm_eq, hlsb_eq]
    have hpow_lo : 2 ^ ((bbits : Int) + be + 1074 - 1).toNat ≤ u.frac ∧
        u.frac < 2 ^ ((bbits : Int) + be + 1074).toNat ∧
        1 ≤ (bbits : Int) + be + 1074 ∧ (bbits : Int) + be + 1074 ≤ 52 := by
      have h1 := hbe_i1.1; have h2 := hbe_i1.2
      rw [hu_eq] at h1 h2
      have hk1 : 0 < (bbits : Int) + be + 1074 := by
        refine Classical.byContradiction fun hc => ?_
        have hlt1 : pw ((bbits : Int) + be) ≤ pw (-1074) := pw_le (by omega)
        have hfu : (1 : Rat) ≤ (u.frac : Rat) := by exact_mod_cast hu_pos
        have := Rat.mul_le_mul_of_nonneg_right hfu (Rat.le_of_lt (pw_pos (-1074)))
        rw [Rat.one_mul] at this; grind
      have hk2 : (bbits : Int) + be + 1074 ≤ 52 := by
        refine Classical.byContradiction fun hc => ?_
        have hge52 : pw (-1022) ≤ pw ((bbits : Int) + be - 1) := pw_le (by omega)
        have hfu : (u.frac : Rat) < pw ((52 : Nat) : Int) := by
          rw [pw_natCast]; exact Rat.natCast_lt_natCast.2 hfl
        have := Rat.mul_lt_mul_of_pos_right hfu (pw_pos (-1074))
        rw [← pw_add] at this; simp at this; grind
      let ii := ((bbits : Int) + be + 1074).toNat
      have hii_eq : (ii : Int) = (bbits : Int) + be + 1074 := by omega
      have hlo_n : 2 ^ (ii - 1) ≤ u.frac := by
        have : pw ((ii - 1 : Nat) : Int) ≤ (u.frac : Rat) := by
          apply rat_le_of_mul_le_mul_right' _ (pw_pos (-1074))
          rw [← pw_add, show ((ii - 1 : Nat) : Int) + (-1074) = (bbits : Int) + be - 1 by omega]
          exact h1
        rw [pw_natCast] at this; exact Rat.natCast_le_natCast.1 this
      have hhi_n : u.frac < 2 ^ ii := by
        have : (u.frac : Rat) < pw ((ii : Nat) : Int) := by
          apply rat_lt_of_mul_lt_mul_right' _ (pw_pos (-1074))
          rw [← pw_add, show (ii : Int) + (-1074) = (bbits : Int) + be by omega]
          exact h2
        rw [pw_natCast] at this; exact Rat.natCast_lt_natCast.1 this
      exact ⟨by simpa [show ((bbits : Int) + be + 1074 - 1).toNat = ii - 1 by omega] using hlo_n,
        hhi_n, by omega, hk2⟩
    let i : Int := (bbits : Int) + be + ((Bias : Int) + (P - 1) - 1)
    have hi_val : i = (bbits : Int) + be + 1074 := by dsimp [i, Bias, P]
    let ii := i.toNat
    have hii : (ii : Int) = i := by omega
    have hii_bd : 1 ≤ ii ∧ ii ≤ 52 := by omega
    have hfrac_lo : 2 ^ (ii - 1) ≤ u.frac := by
      have := hpow_lo.1; rwa [show (bbits : Int) + be + 1074 - 1 = i - 1 by omega,
        show (i - 1).toNat = ii - 1 by omega] at this
    have hfrac_hi : u.frac < 2 ^ ii := by
      have := hpow_lo.2.1; rwa [show (bbits : Int) + be + 1074 = i by omega] at this
    let x : Nat :=
      if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
      else shl32 (word1 u) (32 - i).toNat
    have hx_bounds : 2 ^ 31 ≤ x ∧ x < 2 ^ 32 ∧
        (x : Rat) * pw (-31) ≤ u.toRat / pw ((bbits : Int) + be - 1) ∧
        u.toRat / pw ((bbits : Int) + be - 1) < ((x : Rat) + 1) * pw (-31) := by
      have hrat_eq : u.toRat / pw ((bbits : Int) + be - 1) = (u.frac : Rat) * pw (1 - (ii : Int)) := by
        rw [hu_eq, Rat.div_def, ← pw_neg, Rat.mul_assoc, ← pw_add]; congr 2; omega
      by_cases hi32 : 32 < i
      · have hsh : (64 - i).toNat = 64 - ii := by omega
        have hd_s : (i - 32).toNat = ii - 32 := by omega
        have hx_eq : x = u.frac / 2 ^ (ii - 32) := by
          dsimp [x]; rw [ite_eq_left hi32, hsh, hd_s, hw0, hw1, hbe0]
          have hw0' : (0 + 0 * 2 ^ 20 + u.frac / 2 ^ 32) = u.frac / 2 ^ 32 := by omega
          rw [hw0']
          have hw0_lt : u.frac / 2 ^ 32 < 2 ^ (ii - 32) := by
            rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 2 ^ 32), ← Nat.pow_add,
              show ii - 32 + 32 = ii by omega]; exact hfrac_hi
          have hsh_eq : shl32 (u.frac / 2 ^ 32) (64 - ii) = (u.frac / 2 ^ 32) * 2 ^ (64 - ii) := by
            unfold shl32; apply Nat.mod_eq_of_lt
            calc (u.frac / 2 ^ 32) * 2 ^ (64 - ii) < 2 ^ (ii - 32) * 2 ^ (64 - ii) :=
                  Nat.mul_lt_mul_of_pos_right hw0_lt (Nat.two_pow_pos _)
              _ = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
          have hrem_lt : (u.frac % 2 ^ 32) / 2 ^ (ii - 32) < 2 ^ (64 - ii) := by
            rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add,
              show 64 - ii + (ii - 32) = 32 by omega]; exact Nat.mod_lt _ (by decide)
          rw [hsh_eq, Nat.or_comm, hpw_or _ (64 - ii) _ hrem_lt]
          have hdec := Nat.div_add_mod u.frac (2 ^ 32)
          have h32 : 2 ^ 32 = 2 ^ (64 - ii) * 2 ^ (ii - 32) := by rw [← Nat.pow_add]; congr 1; omega
          calc (u.frac / 2 ^ 32) * 2 ^ (64 - ii) + (u.frac % 2 ^ 32) / 2 ^ (ii - 32)
              = (u.frac % 2 ^ 32 + ((u.frac / 2 ^ 32) * 2 ^ (64 - ii)) * 2 ^ (ii - 32)) / 2 ^ (ii - 32) := by
                rw [Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.add_comm]
            _ = u.frac / 2 ^ (ii - 32) := by congr 1; rw [Nat.mul_assoc, ← h32]; omega
        rw [hx_eq, hrat_eq]
        have hx_lo : 2 ^ 31 ≤ u.frac / 2 ^ (ii - 32) := by
          rw [Nat.le_div_iff_mul_le (Nat.two_pow_pos _), ← Nat.pow_add,
            show 31 + (ii - 32) = ii - 1 by omega]; exact hfrac_lo
        have hx_hi : u.frac / 2 ^ (ii - 32) < 2 ^ 32 := by
          rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add,
            show 32 + (ii - 32) = ii by omega]; exact hfrac_hi
        have hdm := Nat.div_add_mod u.frac (2 ^ (ii - 32))
        have hrm := Nat.mod_lt u.frac (Nat.two_pow_pos (ii - 32))
        have hlo_f : (u.frac / 2 ^ (ii - 32)) * 2 ^ (ii - 32) ≤ u.frac := by
          rw [Nat.mul_comm]; omega
        have hhi_f : u.frac < (u.frac / 2 ^ (ii - 32) + 1) * 2 ^ (ii - 32) := by
          rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm]; omega
        have hpow_id : pw ((ii - 32 : Nat) : Int) * pw (1 - (ii : Int)) = pw (-31) := by
          rw [← pw_add]; congr 1; omega
        refine ⟨hx_lo, hx_hi, ?_, ?_⟩
        · have h1 : ((u.frac / 2 ^ (ii - 32) : Nat) : Rat) * pw ((ii - 32 : Nat) : Int) ≤ (u.frac : Rat) := by
            rw [pw_natCast]; exact_mod_cast hlo_f
          have := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (1 - (ii : Int))))
          rwa [Rat.mul_assoc, hpow_id] at this
        · have h1 : (u.frac : Rat) < ((u.frac / 2 ^ (ii - 32) + 1 : Nat) : Rat) * pw ((ii - 32 : Nat) : Int) := by
            rw [pw_natCast]; exact_mod_cast hhi_f
          have := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (1 - (ii : Int)))
          rw [Rat.mul_assoc, hpow_id, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl] at this
          exact this
      · have hsh : (32 - i).toNat = 32 - ii := by omega
        have hx_eq : x = u.frac * 2 ^ (32 - ii) := by
          dsimp [x]; rw [ite_eq_right hi32, hsh, hw1]
          have hfu32 : u.frac < 2 ^ 32 := Nat.lt_of_lt_of_le hfrac_hi (Nat.pow_le_pow_right (by decide) (by omega))
          rw [Nat.mod_eq_of_lt hfu32]
          unfold shl32; apply Nat.mod_eq_of_lt
          calc u.frac * 2 ^ (32 - ii) < 2 ^ ii * 2 ^ (32 - ii) :=
                Nat.mul_lt_mul_of_pos_right hfrac_hi (Nat.two_pow_pos _)
            _ = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
        rw [hx_eq, hrat_eq]
        have hx_lo : 2 ^ 31 ≤ u.frac * 2 ^ (32 - ii) := by
          calc 2 ^ 31 = 2 ^ (ii - 1) * 2 ^ (32 - ii) := by rw [← Nat.pow_add]; congr 1; omega
            _ ≤ u.frac * 2 ^ (32 - ii) := Nat.mul_le_mul_right _ hfrac_lo
        have hx_hi : u.frac * 2 ^ (32 - ii) < 2 ^ 32 := by
          calc u.frac * 2 ^ (32 - ii) < 2 ^ ii * 2 ^ (32 - ii) :=
                Nat.mul_lt_mul_of_pos_right hfrac_hi (Nat.two_pow_pos _)
            _ = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
        have heq_r : ((u.frac * 2 ^ (32 - ii) : Nat) : Rat) * pw (-31) = (u.frac : Rat) * pw (1 - (ii : Int)) := by
          rw [Rat.natCast_mul, ← pw_natCast, Rat.mul_assoc, ← pw_add]; congr 2; omega
        rw [heq_r]
        exact ⟨hx_lo, hx_hi, Rat.le_refl, by have := pw_pos (-31); grind⟩
    let d := F64.ofInt x
    obtain ⟨hdf, hdr⟩ := ofInt_small (n := (x : Int)) (by omega)
    rw [Rat.intCast_natCast] at hdr
    have hdx_bits : d.bits = 1054 * 2 ^ 52 + (x - 2 ^ 31) * 2 ^ 21 := by
      have hdec := encode_decode false (m := x * 2 ^ 21) (e := -21) (by omega) (by decide)
        (Or.inl (by omega)) (by decide)
      have hval_d : (ofBits (binary64.encode false (some (x * 2 ^ 21, -21)))).toRat = (x : Rat) := by
        rw [toRat_decoded hdec]; simp only [Bool.false_eq_true, ↓reduceIte]
        rw [Rat.natCast_mul, ← pw_natCast, Rat.mul_assoc, ← pw_add]; simp
      have hd_eq : d = ofBits (binary64.encode false (some (x * 2 ^ 21, -21))) :=
        toRat_inj hdf hdec.finite (by
          cases hc : d.isZero
          · rfl
          · exfalso; rw [toRat_of_isZero hc] at hdr
            have : (0 : Rat) < (x : Rat) := natCast_pos' (by omega); grind)
          (by rw [hdr, hval_d])
      rw [hd_eq, encode_some]
      simp only [Bool.false_eq_true, ↓reduceIte, show ¬ x * 2 ^ 21 < 2 ^ 52 by omega]
      have hbi : ((-21 : Int) - binary64.etiny + 1).toNat = 1054 := by decide
      have hlt64 : 1054 * 2 ^ 52 + (x * 2 ^ 21 - 2 ^ 52) < 2 ^ 64 := by omega
      have heq_f : binary64.p - 1 = 52 := by decide
      change (F64.ofBits (0 + (((-21 : Int) - binary64.etiny + 1).toNat * 2 ^ (binary64.p - 1) +
        (x * 2 ^ 21 - 2 ^ (binary64.p - 1))))).bits = _
      rw [hbi, heq_f, Nat.zero_add, bits_ofBits_of_lt hlt64]
      have hsub : x * 2 ^ 21 - 2 ^ 52 = (x - 2 ^ 31) * 2 ^ 21 := by
        rw [Nat.sub_mul]
      rw [hsub]
    have hshift_bits : (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1)).bits =
        1023 * 2 ^ 52 + (x - 2 ^ 31) * 2 ^ 21 := by
      unfold setWord0 mkWords word0 word1
      rw [hdx_bits, bits_ofBits]
      have : Exp_msk1 = 2 ^ 20 := rfl
      rw [this]; omega
    let d2' := setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1)
    have hd2_s : d2'.sign = false := by
      unfold F64.sign; rw [hshift_bits]; simp [show ¬ 2 ^ 63 ≤ 1023 * 2 ^ 52 + (x - 2 ^ 31) * 2 ^ 21 by omega]
    have hd2_be : d2'.bexp = 1023 := by unfold F64.bexp; rw [hshift_bits]; omega
    have hd2_fr : d2'.frac = (x - 2 ^ 31) * 2 ^ 21 := by unfold F64.frac; rw [hshift_bits]; omega
    have hd2_fin : d2'.isFinite = true := by rw [isFinite_eq, hd2_be]; omega
    have hd2_rat : d2'.toRat = (x : Rat) * pw (-31) := by
      rw [toRat_of_finite hd2_fin, hd2_s, ite_eq_right (by decide)]
      have hm : d2'.mant = x * 2 ^ 21 := by
        unfold F64.mant; rw [hd2_be, hd2_fr]
        simp only [show (1023 : Nat) ≠ 0 by decide, ↓reduceIte]
        have : 2 ^ 52 + (x - 2 ^ 31) * 2 ^ 21 = (2 ^ 31 + (x - 2 ^ 31)) * 2 ^ 21 := by
          rw [Nat.add_mul]
        rw [this, show 2 ^ 31 + (x - 2 ^ 31) = x by omega]
      have hl : d2'.lsbExp = -52 := by unfold F64.lsbExp; rw [hd2_be]; rfl
      rw [hm, hl, Rat.natCast_mul, ← pw_natCast, Rat.mul_assoc, ← pw_add]; congr 2
    have hd2_lo : 1 ≤ d2'.toRat := by
      rw [hd2_rat]
      calc (1 : Rat) = pw 0 := pw_zero.symm
        _ = pw ((31 : Nat) : Int) * pw (-31) := by rw [← pw_add]; congr 1
        _ ≤ (x : Rat) * pw (-31) := by
            rw [pw_natCast]; exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hx_bounds.1) (Rat.le_of_lt (pw_pos _))
    have hd2_hi : d2'.toRat < 2 := by
      rw [hd2_rat]
      calc (x : Rat) * pw (-31) < pw ((32 : Nat) : Int) * pw (-31) := by
            rw [pw_natCast]; exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hx_bounds.2.1) (pw_pos _)
        _ = pw 1 := by rw [← pw_add]; congr 1
        _ = 2 := pw_one
    have hi1_eq : i - ((Bias : Int) + (P - 1) - 1 + 1) = (bbits : Int) + be - 1 := by
      dsimp [i, Bias, P]; omega
    refine ⟨hd2_fin, hd2_s, hd2_lo, hd2_hi, by omega, by omega, hi1_eq, ?_, ?_, ?_, ?_⟩
    · rw [hi1_eq]; exact hbe_i1.1
    · rw [hi1_eq, show (bbits : Int) + be - 1 + 1 = (bbits : Int) + be by omega]; exact hbe_i1.2
    · rw [hd2_rat, hi1_eq]; exact hx_bounds.2.2.1
    · rw [hd2_rat, hi1_eq]; have := hx_bounds.2.2.2; grind
  · have hbe_ne : (u.bexp != 0) = true := by simp [hbe0]
    simp only [hbe_ne, ↓reduceIte]
    have hbe_ge : 1 ≤ u.bexp := by omega
    have hbe_le : u.bexp ≤ 2046 := by omega
    have hm_eq : u.mant = 2 ^ 52 + u.frac := by unfold F64.mant; simp [hbe0]
    have hlsb_eq : u.lsbExp = (u.bexp : Int) - 1075 := by unfold F64.lsbExp; omega
    have hu_eq : u.toRat = ((2 ^ 52 + u.frac : Nat) : Rat) * pw ((u.bexp : Int) - 1075) := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hm_eq, hlsb_eq]
    have hbb_be : (bbits : Int) + be - 1 = (u.bexp : Int) - Bias := by
      have h1 := hbe_i1.1; have h2 := hbe_i1.2
      have hu_lo : pw ((u.bexp : Int) - Bias) ≤ u.toRat := by
        rw [hu_eq]
        calc pw ((u.bexp : Int) - Bias) = pw ((52 : Nat) : Int) * pw ((u.bexp : Int) - 1075) := by
              rw [← pw_add]; congr 1; unfold Bias; omega
          _ ≤ ((2 ^ 52 + u.frac : Nat) : Rat) * pw ((u.bexp : Int) - 1075) := by
              rw [pw_natCast]; exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
      have hu_hi : u.toRat < pw ((u.bexp : Int) - Bias + 1) := by
        rw [hu_eq]
        calc ((2 ^ 52 + u.frac : Nat) : Rat) * pw ((u.bexp : Int) - 1075)
            < pw ((53 : Nat) : Int) * pw ((u.bexp : Int) - 1075) := by
              rw [pw_natCast]; exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by omega)) (pw_pos _)
          _ = pw ((u.bexp : Int) - Bias + 1) := by rw [← pw_add]; congr 1; unfold Bias; omega
      have hlt1 : ¬ (bbits : Int) + be - 1 < (u.bexp : Int) - Bias := by
        intro hc
        have := pw_le (a := (bbits : Int) + be) (b := (u.bexp : Int) - Bias) (by omega); grind
      have hlt2 : ¬ (u.bexp : Int) - Bias < (bbits : Int) + be - 1 := by
        intro hc
        have := pw_le (a := (u.bexp : Int) - Bias + 1) (b := (bbits : Int) + be - 1) (by omega); grind
      omega
    let d2' := mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u)
    have hbits : d2'.bits = 1023 * 2 ^ 52 + u.frac := by
      change (F64.ofBits (((word0 u &&& Frac_mask) ||| Exp_1) * 2 ^ 32 + word1 u)).bits = _
      rw [bits_ofBits, frac_word u, hw1, show Exp_1 = 1023 * 2 ^ 20 by decide, hpw_or _ 20 1023 hfh]
      omega
    have hd2_s : d2'.sign = false := by
      unfold F64.sign; rw [hbits]; simp [show ¬ 2 ^ 63 ≤ 1023 * 2 ^ 52 + u.frac by omega]
    have hd2_be : d2'.bexp = 1023 := by unfold F64.bexp; rw [hbits]; omega
    have hd2_fr : d2'.frac = u.frac := by
      unfold F64.frac; rw [hbits, Nat.mul_comm 1023, Nat.mul_add_mod, Nat.mod_eq_of_lt hfl]; rfl
    have hd2_fin : d2'.isFinite = true := by rw [isFinite_eq, hd2_be]; omega
    have hd2_rat : d2'.toRat = u.toRat / pw ((u.bexp : Int) - Bias) := by
      rw [toRat_of_finite hd2_fin, hd2_s, ite_eq_right (by decide), hu_eq, Rat.div_def, ← pw_neg, Rat.mul_assoc, ← pw_add]
      have hm : d2'.mant = 2 ^ 52 + u.frac := by unfold F64.mant; rw [hd2_be, hd2_fr]; simp
      have hl : d2'.lsbExp = -52 := by unfold F64.lsbExp; rw [hd2_be]; rfl
      rw [hm, hl]; congr 2; unfold Bias; omega
    have hd2_lo : 1 ≤ d2'.toRat := by
      rw [hd2_rat, rat_le_div_iff (pw_pos _), Rat.one_mul, ← hbb_be]; exact hbe_i1.1
    have hd2_hi : d2'.toRat < 2 := by
      rw [hd2_rat, Rat.div_lt_iff (pw_pos _)]
      calc u.toRat < pw ((bbits : Int) + be) := hbe_i1.2
        _ = pw (((u.bexp : Int) - Bias) + 1) := by congr 1; omega
        _ = 2 * pw ((u.bexp : Int) - Bias) := pw_succ _
    refine ⟨hd2_fin, hd2_s, hd2_lo, hd2_hi, by unfold Bias; omega, by unfold Bias; omega,
      hbb_be.symm, ?_, ?_, by rw [hd2_rat]; exact Rat.le_refl, by rw [hd2_rat]; have := pw_pos (-31); grind⟩
    · rw [← hbb_be]; exact hbe_i1.1
    · rw [show (u.bexp : Int) - Bias + 1 = (bbits : Int) + be by omega]; exact hbe_i1.2

/-- Exact invariants of `dtoaBig`'s setup before entering `fixedDigits` (modes 2 and 3). -/
theorem dtoaBig_fixed_setup {u : F64} {b0 : Bigint} {be : Int} {bbits : Nat}
    {denorm k_check : Bool} {b20 s20 : Int} {b5 s5 : Nat} {k0 ilim0 ilim1 ndigits : Int}
    (mode : Nat) (hmode : mode = 2 ∨ mode = 3)
    (hf : u.isFinite = true) (hs : u.sign = false) (hz : u.isZero = false)
    (hd2b : d2b u = (b0, be, bbits))
    (hb0_norm : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hpow_eq : (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) /
        (pw s20 * ((5 ^ s5 : Nat) : Rat)) = u.toRat / pow10Q k0)
    (hk0_lo : -324 ≤ k0) (hk0_hi : k0 ≤ 308)
    (hb5_hi : b5 ≤ 324) (hs5_hi : s5 ≤ 308)
    (hb20_nn : 0 ≤ b20) (hs20_nn : 0 ≤ s20)
    (hu_lo : pow10Q k0 * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k0 + 1))
    (hkc_f : k_check = false → pow10Q k0 ≤ u.toRat) :
    let lr := mode == 0
    let m20 := b20
    let m5 := b5
    let i0 : Int := if denorm then be + ((Bias : Int) + (P - 1) - 1 + 1) else 1 + (P : Int) - bbits
    let (b21, s21, mhi0) := if lr then (b20 + i0, s20 + i0, i2b 1) else (b20, s20, i2b 1)
    let (b22, _, s22) := if 0 < m20 && 0 < s21 then let i := min m20 s21; (b21 - i, m20 - i, s21 - i) else (b21, m20, s21)
    let (b1, mhi1) := if 0 < b5 then (pow5mult b0 b5, mhi0) else (b0, mhi0)
    let S0 := if 0 < s5 then pow5mult (i2b 1) s5 else i2b 1
    let i := dshift S0 s22
    let b2 := if 0 < b22 + i then lshift b1 (b22 + i).toNat else b1
    let S1 := if 0 < s22 + i then lshift S0 (s22 + i).toNat else S0
    let (b3, _, k, _) :=
      if k_check && decide (cmp b2 S1 < 0) then (multadd b2 10 0, mhi1, k0 - 1, ilim1)
      else (b2, mhi1, k0, ilim0)
    Normal b3 ∧ Normal S1 ∧ b3.val ≠ 0 ∧ S1.val ≠ 0 ∧
      2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧
      S1.val ≤ b3.val ∧ b3.val < 10 * S1.val ∧
      (b3.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q k ∧
      ∃ t : Nat, t ≤ 1090 ∧ S1.val ∣ 10 ^ t * b3.val := by
  have hlr : (mode == 0) = false := by rcases hmode with rfl | rfl <;> decide
  dsimp only
  simp only [hlr, Bool.false_eq_true, ↓reduceIte]
  let p2 : Int × Int × Int :=
    if (decide (0 < b20) && decide (0 < s20)) = true then
      let i := min b20 s20; (b20 - i, b20 - i, s20 - i)
    else (b20, b20, s20)
  let p3 : Bigint × Bigint := if 0 < b5 then (pow5mult b0 b5, i2b 1) else (b0, i2b 1)
  let S0 : Bigint := if 0 < s5 then pow5mult (i2b 1) s5 else i2b 1
  let ii : Nat := dshift S0 p2.2.2
  let b2 : Bigint := if 0 < p2.1 + ii then lshift p3.1 (p2.1 + ii).toNat else p3.1
  let S1 : Bigint := if 0 < p2.2.2 + ii then lshift S0 (p2.2.2 + ii).toNat else S0
  let p4 : Bigint × Bigint × Int × Int :=
    if (k_check && decide (cmp b2 S1 < 0)) = true then (multadd b2 10 0, p3.2, k0 - 1, ilim1)
    else (b2, p3.2, k0, ilim0)
  change Normal p4.1 ∧ Normal S1 ∧ p4.1.val ≠ 0 ∧ S1.val ≠ 0 ∧
    2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧
    S1.val ≤ p4.1.val ∧ p4.1.val < 10 * S1.val ∧
    (p4.1.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q p4.2.2.1 ∧
    ∃ t : Nat, t ≤ 1090 ∧ S1.val ∣ 10 ^ t * p4.1.val
  have hb1_spec : Normal p3.1 ∧ p3.1.val = b0.val * 5 ^ b5 := by
    have : p3.1 = if 0 < b5 then pow5mult b0 b5 else b0 := by dsimp [p3]; split <;> rfl
    rw [this]
    by_cases h5 : 0 < b5
    · simp only [h5, ↓reduceIte]
      exact ⟨pow5mult_normal hb0_norm hb0_nz, pow5multValue_proven b0 b5 (by omega)⟩
    · have : b5 = 0 := by omega
      simp [this, hb0_norm]
  have hS0_spec : Normal S0 ∧ S0.val = 5 ^ s5 := by
    dsimp [S0]
    by_cases h5 : 0 < s5
    · simp only [h5, ↓reduceIte]
      have h1n : Normal (i2b 1) := normal_i2b (by decide)
      have h1v : (i2b 1).val = 1 := s2bValue_proven.2 1
      refine ⟨pow5mult_normal h1n (by omega), ?_⟩
      rw [pow5multValue_proven (i2b 1) s5 (by omega), h1v, Nat.one_mul]
    · have : s5 = 0 := by omega
      subst this; simp [normal_i2b (by decide : 1 < 2 ^ 32), s2bValue_proven.2 1]
  have hS0_nz : S0.val ≠ 0 := by rw [hS0_spec.2]; exact nat_pow_ne_zero (by decide) s5
  have hb1_nz : p3.1.val ≠ 0 := by rw [hb1_spec.2]; exact Nat.mul_ne_zero hb0_nz (nat_pow_ne_zero (by decide) b5)
  have hs22_le : b20 - s20 = p2.1 - p2.2.2 := by
    dsimp [p2]; split <;> simp only [Int.min_def] <;> (try split) <;> omega
  have hp2_nn : 0 ≤ p2.1 ∧ 0 ≤ p2.2.2 := by
    dsimp [p2]; split <;> simp only [Int.min_def] <;> (try split) <;> omega
  have hS1_spec : Normal S1 ∧ 2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧ S1.val = S0.val * 2 ^ (p2.2.2 + ii).toNat := by
    have hs22_nn : 0 ≤ p2.2.2 := hp2_nn.2
    have hdb := dshift_top_bounds hS0_spec.1 hS0_nz hs22_nn
    dsimp [S1]
    by_cases hpos : 0 < p2.2.2 + ii
    · simp only [hpos, ↓reduceIte]
      exact ⟨lshift_normal hS0_spec.1 hS0_nz, hdb.1, hdb.2, lshiftValue_proven S0 _ hS0_spec.1.limbs⟩
    · have hz' : p2.2.2 + ii = 0 := by omega
      have hz_d : p2.2.2 + (dshift S0 p2.2.2 : Int) = 0 := hz'
      simp only [hz_d] at hdb
      simp only [hz', show ¬ (0 : Int) < 0 by decide, ↓reduceIte]
      have h0 : (0 : Int).toNat = 0 := rfl
      rw [h0] at hdb ⊢
      have heq : lshift S0 0 = S0 := by simp [lshift]
      rw [heq] at hdb
      exact ⟨hS0_spec.1, hdb.1, hdb.2, by simp⟩
  have hb2_spec : Normal b2 ∧ b2.val = p3.1.val * 2 ^ (p2.1 + ii).toNat := by
    dsimp [b2]
    by_cases hpos : 0 < p2.1 + ii
    · simp only [hpos, ↓reduceIte]
      exact ⟨lshift_normal hb1_spec.1 hb1_nz, lshiftValue_proven p3.1 _ hb1_spec.1.limbs⟩
    · have hz' : p2.1 + ii = 0 := by omega
      simp only [hz', show ¬ (0 : Int) < 0 by decide, ↓reduceIte]
      exact ⟨hb1_spec.1, by simp⟩
  have hS1_nz : S1.val ≠ 0 := by
    rw [hS1_spec.2.2.2]; exact Nat.mul_ne_zero hS0_nz (nat_pow_ne_zero (by decide) _)
  have hb2_nz : b2.val ≠ 0 := by
    rw [hb2_spec.2]; exact Nat.mul_ne_zero hb1_nz (nat_pow_ne_zero (by decide) _)
  have hratio_b2 : (b2.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q k0 := by
    rw [hb2_spec.2, hS1_spec.2.2.2, hb1_spec.2, hS0_spec.2, ← hpow_eq]
    rw [Rat.natCast_mul, Rat.natCast_mul, Rat.natCast_mul, ← pw_natCast, ← pw_natCast]
    have hdiff : (p2.1 + ii) - (p2.2.2 + ii) = b20 - s20 := by omega
    have h1 : pw ((p2.1 + ii).toNat : Int) / pw ((p2.2.2 + ii).toNat : Int) = pw b20 / pw s20 := by
      rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]; congr 1; omega
    have h5ne : ((5 ^ s5 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
    simp only [Rat.div_def] at h1 ⊢
    have hp1_ne := pw_ne ((p2.2.2 + ii).toNat : Int)
    have hp2_ne := pw_ne s20
    have hmul_inv : ∀ (a b : Rat), a ≠ 0 → b ≠ 0 → (a * b)⁻¹ = a⁻¹ * b⁻¹ := fun a b ha hb =>
      Rat.inv_eq_of_mul_eq_one (by
        calc a * b * (a⁻¹ * b⁻¹) = a * (b * (b⁻¹ * a⁻¹)) := by
              rw [Rat.mul_assoc, Rat.mul_comm a⁻¹ b⁻¹]
          _ = a * ((b * b⁻¹) * a⁻¹) := by rw [← Rat.mul_assoc b]
          _ = a * a⁻¹ := by rw [Rat.mul_inv_cancel b hb, Rat.one_mul]
          _ = 1 := Rat.mul_inv_cancel a ha)
    have hi1 := hmul_inv (pw ((p2.2.2 + ii).toNat : Int)) ((5 ^ s5 : Nat) : Rat) hp1_ne h5ne
    have hi2 := hmul_inv (pw s20) ((5 ^ s5 : Nat) : Rat) hp2_ne h5ne
    rw [Rat.mul_comm ((5 ^ s5 : Nat) : Rat) (pw ((p2.2.2 + ii).toNat : Int)), hi1, hi2]
    calc (b0.val : Rat) * ((5 ^ b5 : Nat) : Rat) * pw ((p2.1 + ii).toNat : Int) *
            ((pw ((p2.2.2 + ii).toNat : Int))⁻¹ * ((5 ^ s5 : Nat) : Rat)⁻¹)
        = (b0.val : Rat) * ((5 ^ b5 : Nat) : Rat) *
            (pw ((p2.1 + ii).toNat : Int) * (pw ((p2.2.2 + ii).toNat : Int))⁻¹) *
            ((5 ^ s5 : Nat) : Rat)⁻¹ := by
          simp [Rat.mul_assoc]
      _ = (b0.val : Rat) * ((5 ^ b5 : Nat) : Rat) *
            (pw b20 * (pw s20)⁻¹) * ((5 ^ s5 : Nat) : Rat)⁻¹ := by rw [h1]
      _ = (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) *
            ((pw s20)⁻¹ * ((5 ^ s5 : Nat) : Rat)⁻¹) := by
          simp only [Rat.mul_assoc]
          rw [← Rat.mul_assoc ((5 ^ b5 : Nat) : Rat) (pw b20),
              Rat.mul_comm ((5 ^ b5 : Nat) : Rat) (pw b20),
              Rat.mul_assoc (pw b20)]
  have hb3_all : Normal p4.1 ∧ p4.1.val ≠ 0 ∧ S1.val ≤ p4.1.val ∧ p4.1.val < 10 * S1.val ∧
      (p4.1.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q p4.2.2.1 ∧
      -324 ≤ p4.2.2.1 ∧ p4.2.2.1 ≤ 308 := by
    dsimp [p4]
    by_cases hc : k_check && decide (cmp b2 S1 < 0)
    · simp only [hc, ↓reduceIte]
      have hcmp' : cmp b2 S1 < 0 := by simp only [Bool.and_eq_true, decide_eq_true_eq] at hc; exact hc.2
      have hlt : b2.val < S1.val := (cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).1.1 hcmp'
      have hmn := multadd_normal hb2_spec.1 (m := 10) (a := 0) (by decide) (by decide) (by decide)
      have hmv := multadd_val b2 10 0
      have hS1_pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (by omega)
      have hb2_ge14 : (1 / 4 : Rat) * (S1.val : Rat) ≤ (b2.val : Rat) := by
        have h1 : (1 / 4 : Rat) ≤ (b2.val : Rat) / (S1.val : Rat) := by
          rw [hratio_b2, rat_le_div_iff (pow10Q_pos k0)]; grind
        exact (rat_le_div_iff hS1_pos).1 h1
      have hge_S1 : S1.val ≤ (multadd b2 10 0).val := by
        rw [hmv, Nat.add_zero]
        have : (S1.val : Rat) ≤ ((b2.val * 10 : Nat) : Rat) := by
          rw [Rat.natCast_mul]; grind
        exact Rat.natCast_le_natCast.1 this
      have hk0_gt : -324 < k0 := by
        refine Classical.byContradiction fun hle => ?_
        have hkeq : k0 = -324 := by omega
        have h1 : pow10Q (-324) ≤ pw (-1074) := by decide +kernel
        have h2 : pw (-1074) ≤ u.toRat := by
          rw [← hb_val]
          have : (1 : Rat) ≤ (b0.val : Rat) := by exact_mod_cast (show 1 ≤ b0.val by omega)
          have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt (pw_pos be))
          have := pw_le hbe_lo; grind
        have : (1 : Rat) ≤ (b2.val : Rat) / (S1.val : Rat) := by
          rw [hratio_b2, hkeq, rat_le_div_iff (pow10Q_pos (-324))]; grind
        have := (rat_le_div_iff hS1_pos).1 this
        have : S1.val ≤ b2.val := Rat.natCast_le_natCast.1 (by simpa using this)
        omega
      have hrat : ((multadd b2 10 0).val : Rat) / (S1.val : Rat) = u.toRat / pow10Q (k0 - 1) := by
        rw [hmv, Nat.add_zero, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl]
        have h1 : (b2.val : Rat) * 10 / (S1.val : Rat) = (b2.val : Rat) / (S1.val : Rat) * 10 := by
          simp only [Rat.div_def]; grind
        rw [h1, hratio_b2]
        have h2 : pow10Q k0 = 10 * pow10Q (k0 - 1) := by
          have hs' := pow10Q_succ (k0 - 1)
          rwa [show k0 - 1 + 1 = k0 by omega] at hs'
        rw [h2]; simp only [Rat.div_def]
        have hinv : (10 * pow10Q (k0 - 1))⁻¹ = (10 : Rat)⁻¹ * (pow10Q (k0 - 1))⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pow10Q_ne (k0 - 1); grind)
        rw [hinv]; grind
      exact ⟨hmn, by omega, hge_S1, by omega, hrat, by omega, by omega⟩
    · simp only [hc, Bool.false_eq_true, ↓reduceIte]
      have hS1_pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (by omega)
      have hge_S1 : S1.val ≤ b2.val := by
        by_cases hkc : k_check = false
        · have h1 : (1 : Rat) ≤ (b2.val : Rat) / (S1.val : Rat) := by
            rw [hratio_b2, rat_le_div_iff (pow10Q_pos k0)]; simpa using hkc_f hkc
          exact Rat.natCast_le_natCast.1 (by simpa using (rat_le_div_iff hS1_pos).1 h1)
        · have hkc' : k_check = true := by cases k_check <;> simp_all
          have hnc : ¬ cmp b2 S1 < 0 := by
            intro hlt; simp [hkc', hlt] at hc
          by_cases h0 : cmp b2 S1 = 0
          · have := (cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).2.1.1 h0; omega
          · have := (cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).2.2.1 (by omega); omega
      have hlt_10 : b2.val < 10 * S1.val := by
        have h1 : (b2.val : Rat) / (S1.val : Rat) < 10 := by
          rw [hratio_b2, Rat.div_lt_iff (pow10Q_pos k0)]; simpa [pow10Q_succ] using hu_hi
        have h2 : (b2.val : Rat) < ((10 * S1.val : Nat) : Rat) := by
          rw [Rat.natCast_mul]; exact (Rat.div_lt_iff hS1_pos).1 h1
        exact Rat.natCast_lt_natCast.1 h2
      exact ⟨hb2_spec.1, hb2_nz, hge_S1, hlt_10, hratio_b2, hk0_lo, hk0_hi⟩
  have h5cast : ∀ n : Nat, (5 : Rat) ^ n = ((5 ^ n : Nat) : Rat) := by
    intro n
    induction n with
    | zero => simp
    | succ m ih => rw [Nat.pow_succ, Rat.pow_succ, ih, Rat.natCast_mul]; rfl
  have hdiv : ∃ t : Nat, t ≤ 1090 ∧ S1.val ∣ 10 ^ t * p4.1.val := by
    have hS1_ne : (S1.val : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (by omega))
    have hdvd_of_nat : ∀ (t N : Nat), ((10 ^ t * p4.1.val : Nat) : Rat) / (S1.val : Rat) = (N : Rat) →
        S1.val ∣ 10 ^ t * p4.1.val := by
      intro t N hq
      have hmul : ((10 ^ t * p4.1.val : Nat) : Rat) = ((S1.val * N : Nat) : Rat) := by
        have h1 := (rat_div_eq_iff hS1_ne).1 hq
        rw [Rat.natCast_mul S1.val N, Rat.mul_comm (S1.val : Rat) (N : Rat)]
        exact h1
      exact ⟨N, Rat.natCast_inj.1 hmul⟩
    by_cases hbe_nn : 0 ≤ be
    · have hk_nn : 0 ≤ p4.2.2.1 := by
        have h1 : (1 : Rat) ≤ u.toRat := by
          rw [← hb_val]
          have hbv : (1 : Rat) ≤ (b0.val : Rat) := by exact_mod_cast (show 1 ≤ b0.val by omega)
          have hpe : (1 : Rat) ≤ pw be := by rw [← pw_zero]; exact pw_le hbe_nn
          have := Rat.mul_le_mul_of_nonneg_right hbv (Rat.le_of_lt (pw_pos be))
          grind
        refine Classical.byContradiction fun hlt => ?_
        have h10 : pow10Q (p4.2.2.1 + 1) ≤ 1 := by
          rw [← pow10Q_zero]; exact pow10Q_le (by omega)
        have : u.toRat < pow10Q (p4.2.2.1 + 1) := by
          have : (p4.1.val : Rat) / (S1.val : Rat) < 10 := by
            rw [Rat.div_lt_iff (natCast_pos' (by omega))]
            have : (p4.1.val : Rat) < ((10 * S1.val : Nat) : Rat) := Rat.natCast_lt_natCast.2 hb3_all.2.2.2.1
            rw [Rat.natCast_mul] at this; exact this
          rw [hb3_all.2.2.2.2.1, Rat.div_lt_iff (pow10Q_pos _)] at this
          simpa [pow10Q_succ] using this
        grind
      let t := p4.2.2.1.toNat
      refine ⟨t, by omega, hdvd_of_nat t (b0.val * 2 ^ be.toNat) ?_⟩
      rw [Rat.natCast_mul, Rat.natCast_mul, ← pw_natCast, show (be.toNat : Int) = be by omega, hb_val]
      have h1 : ((10 ^ t : Nat) : Rat) * (p4.1.val : Rat) / (S1.val : Rat) =
          ((10 ^ t : Nat) : Rat) * ((p4.1.val : Rat) / (S1.val : Rat)) := by
        simp only [Rat.div_def]; grind
      rw [h1, hb3_all.2.2.2.2.1, ← pow10Q_natCast t, show (t : Int) = p4.2.2.1 by omega, Rat.div_def]
      have := pow10Q_ne p4.2.2.1; grind
    · have hk_hi15 : p4.2.2.1 ≤ 15 := by
        have hult : u.toRat < ((10 ^ 16 : Nat) : Rat) := by
          rw [← hb_val]
          have hd2b_s := d2bSpec_proven u hf hs hz
          have hd2b_n := d2b_normal hf hs hz
          rw [hd2b] at hd2b_s hd2b_n
          have hbhi : b0.val < 2 ^ bbits := hd2b_s.2.2.2
          have hbb_le : bbits ≤ 53 := hd2b_n.2.2.2.2.2
          have hb_lt53 : (b0.val : Rat) < pw 53 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
            exact Rat.natCast_lt_natCast.2 (Nat.lt_of_lt_of_le hbhi (Nat.pow_le_pow_right (by decide) hbb_le))
          have hpw_le : pw be ≤ pw (-1) := pw_le (by omega)
          have t1 : (b0.val : Rat) * pw be ≤ (b0.val : Rat) * pw (-1) :=
            Rat.mul_le_mul_of_nonneg_left hpw_le Rat.natCast_nonneg
          have t2 : (b0.val : Rat) * pw (-1) < pw 53 * pw (-1) :=
            Rat.mul_lt_mul_of_pos_right hb_lt53 (pw_pos (-1))
          have t3 : pw 53 * pw (-1) = pw 52 := by rw [← pw_add]; congr 1
          have h2 : pw 52 < ((10 ^ 16 : Nat) : Rat) := by decide +kernel
          grind
        refine Classical.byContradiction fun hgt => ?_
        have hge16 : ((10 ^ 16 : Nat) : Rat) ≤ pow10Q p4.2.2.1 := by
          rw [← pow10Q_natCast 16]; exact pow10Q_le (by omega)
        have h1 : (1 : Rat) ≤ (p4.1.val : Rat) / (S1.val : Rat) := by
          rw [rat_le_div_iff (natCast_pos' (by omega))]
          simpa using (Rat.natCast_le_natCast.2 hb3_all.2.2.1)
        rw [hb3_all.2.2.2.2.1, rat_le_div_iff (pow10Q_pos _)] at h1
        grind
      have hk_ge_be : be ≤ p4.2.2.1 := by
        have h1 : pow10Q be ≤ u.toRat := by
          rw [← hb_val]
          have hbv : (1 : Rat) ≤ (b0.val : Rat) := by exact_mod_cast (show 1 ≤ b0.val by omega)
          have h5 : (5 : Rat) ^ be ≤ 1 := by
            obtain ⟨n, hn⟩ : ∃ n : Nat, be = -(n : Int) := ⟨(-be).toNat, by omega⟩
            rw [hn, Rat.zpow_neg, Rat.zpow_natCast]
            have hge1 : (1 : Rat) ≤ (5 : Rat) ^ n := by rw [h5cast]; exact_mod_cast Nat.one_le_pow n 5 (by decide)
            have hp : (0 : Rat) < (5 : Rat) ^ n := by rw [h5cast]; exact natCast_pos' (Nat.pow_pos (by decide))
            apply rat_le_of_mul_le_mul_right' _ hp
            rw [Rat.inv_mul_cancel _ (Rat.ne_of_gt hp), Rat.one_mul]; exact hge1
          rw [pow10Q_mul_pw]
          have := Rat.mul_le_mul_of_nonneg_right h5 (Rat.le_of_lt (pw_pos be))
          have := Rat.mul_le_mul_of_nonneg_right hbv (Rat.le_of_lt (pw_pos be))
          grind
        have h2 : u.toRat < pow10Q (p4.2.2.1 + 1) := by
          have : (p4.1.val : Rat) / (S1.val : Rat) < 10 := by
            rw [Rat.div_lt_iff (natCast_pos' (by omega))]
            have : (p4.1.val : Rat) < ((10 * S1.val : Nat) : Rat) := Rat.natCast_lt_natCast.2 hb3_all.2.2.2.1
            rw [Rat.natCast_mul] at this; exact this
          rw [hb3_all.2.2.2.2.1, Rat.div_lt_iff (pow10Q_pos _)] at this
          simpa [pow10Q_succ] using this
        refine Classical.byContradiction fun hlt => ?_
        have := pow10Q_le (a := p4.2.2.1 + 1) (b := be) (by omega); grind
      let t := (p4.2.2.1 - be).toNat
      refine ⟨t, by omega, hdvd_of_nat t (b0.val * 5 ^ (-be).toNat) ?_⟩
      have h1 : ((10 ^ t * p4.1.val : Nat) : Rat) / (S1.val : Rat) =
          pow10Q (p4.2.2.1 - be) * ((p4.1.val : Rat) / (S1.val : Rat)) := by
        rw [Rat.natCast_mul, ← pow10Q_natCast t, show (t : Int) = p4.2.2.1 - be by omega]
        simp only [Rat.div_def]; grind
      rw [h1, hb3_all.2.2.2.2.1, pow10Q_sub, ← hb_val]
      have h2 : (pow10Q p4.2.2.1 / pow10Q be) * ((b0.val : Rat) * pw be / pow10Q p4.2.2.1) =
          (b0.val : Rat) * (pw be / pow10Q be) := by
        have := pow10Q_ne p4.2.2.1; have := pow10Q_ne be
        simp only [Rat.div_def]; grind
      rw [h2, pow10Q_mul_pw, Rat.natCast_mul]
      have h3 : pw be / ((5 : Rat) ^ be * pw be) = ((5 ^ (-be).toNat : Nat) : Rat) := by
        obtain ⟨n, hn⟩ : ∃ n : Nat, be = -(n : Int) := ⟨(-be).toNat, by omega⟩
        rw [show (-be).toNat = n by omega, hn, Rat.zpow_neg, Rat.zpow_natCast, h5cast]
        have hp2 := pw_ne (-(n : Int))
        have hp5 : ((5 ^ n : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        simp only [Rat.div_def]
        have hi : (((5 ^ n : Nat) : Rat)⁻¹ * pw (-(n : Int)))⁻¹ = ((5 ^ n : Nat) : Rat) * (pw (-(n : Int)))⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by grind)
        rw [hi]; grind
      rw [h3]
  exact ⟨hb3_all.1, hS1_spec.1, hb3_all.2.1, hS1_nz, hS1_spec.2.1, hS1_spec.2.2.1,
    hb3_all.2.2.1, hb3_all.2.2.2.1, hb3_all.2.2.2.2.1, hdiv⟩

end PyLean.Binary64
