import PyLean.BytesObj.Mem.Contig
import PyLean.BytesObj.Mem.Fortran
import PyLean.BytesObj.Mem.Complex

/-! Proofs for previously open entries in `PyLean.BytesObj.Mem.Entries`. -/

namespace PyLean.BytesObj.Mem

/-! ## Helpers for `Nat.log2`, `rshiftRound`, and IEEE bit packing -/

private theorem rshiftRound_mul_pow (n sh : Nat) : rshiftRound (n * 2 ^ sh) sh = n := by
  unfold rshiftRound
  split
  · next h => subst h; simp
  · next h =>
    have hp : 0 < 2 ^ sh := Nat.two_pow_pos sh
    simp only [Nat.mul_div_cancel n hp, Nat.mul_mod_left, Nat.mul_zero]
    split
    · next hc =>
      rcases hc with hgt | ⟨heq, _⟩
      · exact absurd hgt (Nat.not_lt_of_ge (Nat.zero_le _))
      · exact absurd heq (Nat.ne_of_lt hp)
    · rfl

private theorem pow_log2_le {n : Nat} (hn : n ≠ 0) : 2 ^ Nat.log2 n ≤ n :=
  Nat.log2_self_le hn

private theorem lt_pow_succ_log2 (n : Nat) : n < 2 ^ (Nat.log2 n + 1) := by
  by_cases hn : n = 0
  · subst hn; simp
  · exact (Nat.log2_lt hn).mp (Nat.lt_succ_self _)

private theorem log2_eq_of_bounds {n k : Nat} (h1 : 2 ^ k ≤ n) (h2 : n < 2 ^ (k + 1)) :
    Nat.log2 n = k := by
  have hn : n ≠ 0 := by
    have : 0 < 2 ^ k := Nat.two_pow_pos k
    omega
  apply Nat.le_antisymm
  · exact Nat.le_of_lt_succ ((Nat.log2_lt hn).mpr h2)
  · exact (Nat.le_log2 hn).mpr h1

private theorem log2_mul_pow_eq_52 {f l : Nat} (h1 : 2 ^ l ≤ f) (h2 : f < 2 ^ (l + 1))
    (hl : l ≤ 52) : Nat.log2 (f * 2 ^ (52 - l)) = 52 := by
  apply log2_eq_of_bounds
  · have hm := Nat.mul_le_mul_right (2 ^ (52 - l)) h1
    rw [← Nat.pow_add] at hm
    have he : l + (52 - l) = 52 := by omega
    rwa [he] at hm
  · have hm := Nat.mul_lt_mul_of_pos_right h2 (Nat.two_pow_pos (52 - l))
    rw [← Nat.pow_add] at hm
    have he : l + 1 + (52 - l) = 53 := by omega
    rwa [he] at hm

private theorem dSign_pack (s e f : Nat) (hs : s < 2) (he : e < 2 ^ 11) (hf : f < 2 ^ 52) :
    dSign (s * two63 + e * 2 ^ 52 + f) = s := by
  unfold dSign two63
  have hlt : e * 2 ^ 52 + f < 2 ^ 63 := by
    have hmul : (e + 1) * 2 ^ 52 ≤ 2 ^ 11 * 2 ^ 52 := Nat.mul_le_mul_right _ he
    rw [Nat.add_mul, Nat.one_mul, ← Nat.pow_add] at hmul
    omega
  rw [Nat.add_assoc, Nat.add_comm (s * 2 ^ 63), Nat.add_mul_div_right _ _ (Nat.two_pow_pos 63),
    Nat.div_eq_of_lt hlt, Nat.zero_add, Nat.mod_eq_of_lt hs]

private theorem dExp_pack (s e f : Nat) (he : e < 2 ^ 11) (hf : f < 2 ^ 52) :
    dExp (s * two63 + e * 2 ^ 52 + f) = e := by
  unfold dExp two63
  have hdiv : (s * 2 ^ 63 + e * 2 ^ 52 + f) / 2 ^ 52 = s * 2 ^ 11 + e := by
    have : s * 2 ^ 63 + e * 2 ^ 52 = (s * 2 ^ 11 + e) * 2 ^ 52 := by
      rw [Nat.add_mul, Nat.mul_assoc, ← Nat.pow_add]
    rw [this, Nat.add_comm ((s * 2 ^ 11 + e) * 2 ^ 52) f,
      Nat.add_mul_div_right _ _ (Nat.two_pow_pos 52), Nat.div_eq_of_lt hf, Nat.zero_add]
  rw [hdiv, Nat.add_comm (s * 2 ^ 11) e, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt he]

private theorem dFrac_pack (s e f : Nat) (hf : f < 2 ^ 52) :
    dFrac (s * two63 + e * 2 ^ 52 + f) = f := by
  unfold dFrac two63
  have : s * 2 ^ 63 + e * 2 ^ 52 = (s * 2 ^ 11 + e) * 2 ^ 52 := by
    rw [Nat.add_mul, Nat.mul_assoc, ← Nat.pow_add]
  rw [this, Nat.add_comm ((s * 2 ^ 11 + e) * 2 ^ 52) f,
    Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hf]

private theorem dIsZero_pack_zero (s : Nat) : dIsZero (s * two63) = true := by
  unfold dIsZero two63
  simp [Nat.mul_mod_left]

private theorem dIsZero_pack_pos (s e f : Nat) (he : e < 2 ^ 11) (hf : f < 2 ^ 52)
    (hne : e ≠ 0 ∨ f ≠ 0) : dIsZero (s * two63 + e * 2 ^ 52 + f) = false := by
  unfold dIsZero two63
  have hlt : e * 2 ^ 52 + f < 2 ^ 63 := by
    have hmul : (e + 1) * 2 ^ 52 ≤ 2 ^ 11 * 2 ^ 52 := Nat.mul_le_mul_right _ he
    rw [Nat.add_mul, Nat.one_mul, ← Nat.pow_add] at hmul
    omega
  rw [Nat.add_assoc, Nat.add_comm (s * 2 ^ 63), Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hlt]
  have hpos : 0 < e * 2 ^ 52 + f := by
    rcases hne with h | h
    · have he1 : 1 ≤ e := Nat.pos_of_ne_zero h
      have hmul : 1 * 2 ^ 52 ≤ e * 2 ^ 52 := Nat.mul_le_mul_right (2 ^ 52) he1
      have hp : 0 < 2 ^ 52 := Nat.two_pow_pos 52
      omega
    · omega
  rw [beq_eq_false_iff_ne]
  exact Nat.ne_of_gt hpos

private theorem dMant_pack_pos (s e f : Nat) (he0 : e ≠ 0) (he : e < 2 ^ 11) (hf : f < 2 ^ 52) :
    dMant (s * two63 + e * 2 ^ 52 + f) = (f + 2 ^ 52, (e : Int) - 1075) := by
  unfold dMant
  rw [dExp_pack s e f he hf, dFrac_pack s e f hf]
  exact ite_eq_right he0

private theorem subnormal_frac_bound {f l : Nat} (hl_hi : f < 2 ^ (l + 1)) (hl_le : l ≤ 52) :
    (f - 2 ^ l) * 2 ^ (52 - l) < 2 ^ 52 := by
  have hsub : f - 2 ^ l < 2 ^ l := by
    have : 2 ^ (l + 1) = 2 ^ l + 2 ^ l := by rw [Nat.pow_succ]; omega
    omega
  have hmul : (f - 2 ^ l) * 2 ^ (52 - l) < 2 ^ l * 2 ^ (52 - l) :=
    Nat.mul_lt_mul_of_pos_right hsub (Nat.two_pow_pos _)
  rw [← Nat.pow_add] at hmul
  have : l + (52 - l) = 52 := by omega
  rwa [this] at hmul

private theorem subnormal_mant_eq {f l : Nat} (hl_lo : 2 ^ l ≤ f) (hl_le : l ≤ 52) :
    (f - 2 ^ l) * 2 ^ (52 - l) + 2 ^ 52 = f * 2 ^ (52 - l) := by
  have h2 : 2 ^ 52 = 2 ^ l * 2 ^ (52 - l) := by
    rw [← Nat.pow_add]
    congr 1; omega
  rw [h2, ← Nat.add_mul, Nat.sub_add_cancel hl_lo]

/-! ## Helper: `narrow32` and `pack2` on packed finite doubles -/

private theorem dSign_mul_two63 (s : Nat) (hs : s < 2) : dSign (s * two63) = s := by
  have h := dSign_pack s 0 0 hs (by omega) (Nat.two_pow_pos 52)
  rw [Nat.zero_mul, Nat.add_zero] at h
  exact h

private theorem dExp_mul_two63 (s : Nat) : dExp (s * two63) = 0 := by
  have h := dExp_pack s 0 0 (by omega) (Nat.two_pow_pos 52)
  rw [Nat.zero_mul, Nat.add_zero] at h
  exact h

private theorem narrow32_pack_zero (s : Nat) (hs : s < 2) :
    narrow32 (s * two63) = s * 2 ^ 31 := by
  unfold narrow32
  rw [dSign_mul_two63 s hs, dExp_mul_two63 s, dIsZero_pack_zero s]
  rfl

private theorem pack2_pack_zero (s : Nat) (hs : s < 2) :
    pack2 (s * two63) = .ok (s * 2 ^ 15) := by
  unfold pack2
  rw [dSign_mul_two63 s hs, dIsZero_pack_zero s]
  rfl

private theorem narrow32_subnormal_step (d s m : Nat) (ee : Int)
    (hsign : dSign d = s) (hexp : dExp d ≠ 2047) (hzero : dIsZero d = false)
    (hmant : dMant d = (m, ee)) (hlog : Nat.log2 m = 52)
    (h1 : ¬ ((52 : Int) + ee > 127)) (h2 : ¬ ((52 : Int) + ee ≥ -126)) :
    narrow32 d = s * 2 ^ 31 + rshiftRound m (-(ee + 149)).toNat := by
  unfold narrow32
  rw [hsign, ite_eq_right hexp, hzero]
  change (let (m, ee) := dMant d; let l := Nat.log2 m; let ex : Int := l + ee;
    if ex > 127 then _ else if ex ≥ -126 then _ else s * 2 ^ 31 + rshiftRound m (-(ee + 149)).toNat) = _
  rw [hmant]
  simp only [hlog, show ((52 : Nat) : Int) = 52 from rfl, ite_eq_right h1, ite_eq_right h2]

private theorem narrow32_normal_step (d s m : Nat) (ee : Int)
    (hsign : dSign d = s) (hexp : dExp d ≠ 2047) (hzero : dIsZero d = false)
    (hmant : dMant d = (m, ee)) (hlog : Nat.log2 m = 52)
    (h1 : ¬ ((52 : Int) + ee > 127)) (h2 : (52 : Int) + ee ≥ -126)
    (h3 : ¬ (rshiftRound m 29 ≥ 2 ^ 24)) :
    narrow32 d = s * 2 ^ 31 + ((52 : Int) + ee + 127).toNat * 2 ^ 23 + (rshiftRound m 29 - 2 ^ 23) := by
  unfold narrow32
  rw [hsign, ite_eq_right hexp, hzero]
  change (let (m, ee) := dMant d; let l := Nat.log2 m; let ex : Int := l + ee;
    if ex > 127 then _ else if ex ≥ -126 then
      let m' := rshiftRound m (l - 23);
      if m' ≥ 2 ^ 24 then _ else s * 2 ^ 31 + (ex + 127).toNat * 2 ^ 23 + (m' - 2 ^ 23)
    else _) = _
  rw [hmant]
  simp only [hlog, show ((52 : Nat) : Int) = 52 from rfl, show 52 - 23 = 29 from rfl,
    ite_eq_right h1, ite_eq_left h2, ite_eq_right h3]

private theorem pack2_subnormal_step (d s m : Nat) (ee : Int)
    (hsign : dSign d = s) (hexp : dExp d ≠ 2047) (hzero : dIsZero d = false)
    (hmant : dMant d = (m, ee)) (hlog : Nat.log2 m = 52)
    (h1 : ¬ ((52 : Int) + ee ≥ 16)) (h2 : ¬ ((52 : Int) + ee < -25))
    (h3 : (52 : Int) + ee < -14) :
    pack2 d = .ok (s * 2 ^ 15 + rshiftRound m (-(ee + 24)).toNat) := by
  unfold pack2
  rw [hsign, hzero]
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [ite_eq_right hexp]
  change (let (m, ee) := dMant d; let l := Nat.log2 m; let ex : Int := l + ee;
    if ex ≥ 16 then _ else if ex < -25 then _
    else if ex < -14 then Except.ok (s * 2 ^ 15 + rshiftRound m (-(ee + 24)).toNat)
    else _) = _
  rw [hmant]
  simp only [hlog, show ((52 : Nat) : Int) = 52 from rfl,
    ite_eq_right h1, ite_eq_right h2, ite_eq_left h3]

private theorem pack2_normal_step (d s m : Nat) (ee : Int)
    (hsign : dSign d = s) (hexp : dExp d ≠ 2047) (hzero : dIsZero d = false)
    (hmant : dMant d = (m, ee)) (hlog : Nat.log2 m = 52)
    (h1 : ¬ ((52 : Int) + ee ≥ 16)) (h2 : ¬ ((52 : Int) + ee < -25))
    (h3 : ¬ ((52 : Int) + ee < -14)) (h4 : ¬ (rshiftRound m 42 ≥ 2 ^ 11)) :
    pack2 d = .ok (s * 2 ^ 15 + ((52 : Int) + ee + 15).toNat * 2 ^ 10 + (rshiftRound m 42 - 2 ^ 10)) := by
  unfold pack2
  rw [hsign, hzero]
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [ite_eq_right hexp]
  change (let (m, ee) := dMant d; let l := Nat.log2 m; let ex : Int := l + ee;
    if ex ≥ 16 then _ else if ex < -25 then _ else if ex < -14 then _
    else let m' := rshiftRound m (l - 10);
      if m' ≥ 2 ^ 11 then _ else Except.ok (s * 2 ^ 15 + (ex + 15).toNat * 2 ^ 10 + (m' - 2 ^ 10))) = _
  rw [hmant]
  simp only [hlog, show ((52 : Nat) : Int) = 52 from rfl, show 52 - 10 = 42 from rfl,
    ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4]

private theorem narrow32_pack_subnormal (s l f : Nat) (hs : s < 2) (hl_lo : 2 ^ l ≤ f)
    (hl_hi : f < 2 ^ (l + 1)) (hl_le : l ≤ 22) :
    narrow32 (s * two63 + (l + 874) * 2 ^ 52 + (f - 2 ^ l) * 2 ^ (52 - l)) = s * 2 ^ 31 + f := by
  have hfd_lt : (f - 2 ^ l) * 2 ^ (52 - l) < 2 ^ 52 := subnormal_frac_bound hl_hi (by omega)
  have he_lt : l + 874 < 2 ^ 11 := by omega
  have he_ne0 : l + 874 ≠ 0 := by omega
  have hm_eq : (f - 2 ^ l) * 2 ^ (52 - l) + 2 ^ 52 = f * 2 ^ (52 - l) :=
    subnormal_mant_eq hl_lo (by omega)
  rw [narrow32_subnormal_step _ s (f * 2 ^ (52 - l)) ((l + 874 : Nat) - (1075 : Int))
    (dSign_pack s (l + 874) _ hs he_lt hfd_lt)
    (by rw [dExp_pack s (l + 874) _ he_lt hfd_lt]; omega)
    (dIsZero_pack_pos s (l + 874) _ he_lt hfd_lt (Or.inl he_ne0))
    (by rw [dMant_pack_pos s (l + 874) _ he_ne0 he_lt hfd_lt, hm_eq])
    (log2_mul_pow_eq_52 hl_lo hl_hi (by omega))
    (by omega) (by omega)]
  have hsh : (-(((l + 874 : Nat) : Int) - 1075 + 149)).toNat = 52 - l := by omega
  rw [hsh, rshiftRound_mul_pow]

private theorem narrow32_pack_normal (s e f : Nat) (hs : s < 2) (he0 : 0 < e) (he255 : e < 255)
    (hf : f < 2 ^ 23) :
    narrow32 (s * two63 + (e + 896) * 2 ^ 52 + f * 2 ^ 29) = s * 2 ^ 31 + e * 2 ^ 23 + f := by
  have hfd_lt : f * 2 ^ 29 < 2 ^ 52 := by
    have hmul : f * 2 ^ 29 < 2 ^ 23 * 2 ^ 29 := Nat.mul_lt_mul_of_pos_right hf (Nat.two_pow_pos _)
    rwa [← Nat.pow_add] at hmul
  have he_lt : e + 896 < 2 ^ 11 := by omega
  have he_ne0 : e + 896 ≠ 0 := by omega
  have hm_eq : f * 2 ^ 29 + 2 ^ 52 = (f + 2 ^ 23) * 2 ^ 29 := by rw [Nat.add_mul]
  have hf_lt24 : f + 2 ^ 23 < 2 ^ 24 := by
    have : 2 ^ 24 = 2 ^ 23 + 2 ^ 23 := by rw [Nat.pow_succ]
    omega
  rw [narrow32_normal_step _ s ((f + 2 ^ 23) * 2 ^ 29) ((e + 896 : Nat) - (1075 : Int))
    (dSign_pack s (e + 896) _ hs he_lt hfd_lt)
    (by rw [dExp_pack s (e + 896) _ he_lt hfd_lt]; omega)
    (dIsZero_pack_pos s (e + 896) _ he_lt hfd_lt (Or.inl he_ne0))
    (by rw [dMant_pack_pos s (e + 896) _ he_ne0 he_lt hfd_lt, hm_eq])
    (log2_mul_pow_eq_52 (l := 23) (Nat.le_add_left _ _) hf_lt24 (by omega))
    (by omega) (by omega)
    (by rw [rshiftRound_mul_pow]; omega)]
  have hex_nat : ((52 : Int) + ((e + 896 : Nat) - (1075 : Int)) + 127).toNat = e := by omega
  rw [rshiftRound_mul_pow, hex_nat, Nat.add_sub_cancel]

private theorem pack2_pack_subnormal (s l f : Nat) (hs : s < 2) (hl_lo : 2 ^ l ≤ f)
    (hl_hi : f < 2 ^ (l + 1)) (hl_le : l ≤ 9) :
    pack2 (s * two63 + (l + 999) * 2 ^ 52 + (f - 2 ^ l) * 2 ^ (52 - l)) = .ok (s * 2 ^ 15 + f) := by
  have hfd_lt : (f - 2 ^ l) * 2 ^ (52 - l) < 2 ^ 52 := subnormal_frac_bound hl_hi (by omega)
  have he_lt : l + 999 < 2 ^ 11 := by omega
  have he_ne0 : l + 999 ≠ 0 := by omega
  have hm_eq : (f - 2 ^ l) * 2 ^ (52 - l) + 2 ^ 52 = f * 2 ^ (52 - l) :=
    subnormal_mant_eq hl_lo (by omega)
  rw [pack2_subnormal_step _ s (f * 2 ^ (52 - l)) ((l + 999 : Nat) - (1075 : Int))
    (dSign_pack s (l + 999) _ hs he_lt hfd_lt)
    (by rw [dExp_pack s (l + 999) _ he_lt hfd_lt]; omega)
    (dIsZero_pack_pos s (l + 999) _ he_lt hfd_lt (Or.inl he_ne0))
    (by rw [dMant_pack_pos s (l + 999) _ he_ne0 he_lt hfd_lt, hm_eq])
    (log2_mul_pow_eq_52 hl_lo hl_hi (by omega))
    (by omega) (by omega) (by omega)]
  have hsh : (-(((l + 999 : Nat) : Int) - 1075 + 24)).toNat = 52 - l := by omega
  rw [hsh, rshiftRound_mul_pow]

private theorem pack2_pack_normal (s e f : Nat) (hs : s < 2) (he0 : 0 < e) (he31 : e < 31)
    (hf : f < 2 ^ 10) :
    pack2 (s * two63 + (e + 1008) * 2 ^ 52 + f * 2 ^ 42) = .ok (s * 2 ^ 15 + e * 2 ^ 10 + f) := by
  have hfd_lt : f * 2 ^ 42 < 2 ^ 52 := by
    have hmul : f * 2 ^ 42 < 2 ^ 10 * 2 ^ 42 := Nat.mul_lt_mul_of_pos_right hf (Nat.two_pow_pos _)
    rwa [← Nat.pow_add] at hmul
  have he_lt : e + 1008 < 2 ^ 11 := by omega
  have he_ne0 : e + 1008 ≠ 0 := by omega
  have hm_eq : f * 2 ^ 42 + 2 ^ 52 = (f + 2 ^ 10) * 2 ^ 42 := by rw [Nat.add_mul]
  have hf_lt11 : f + 2 ^ 10 < 2 ^ 11 := by
    have : 2 ^ 11 = 2 ^ 10 + 2 ^ 10 := by rw [Nat.pow_succ]
    omega
  rw [pack2_normal_step _ s ((f + 2 ^ 10) * 2 ^ 42) ((e + 1008 : Nat) - (1075 : Int))
    (dSign_pack s (e + 1008) _ hs he_lt hfd_lt)
    (by rw [dExp_pack s (e + 1008) _ he_lt hfd_lt]; omega)
    (dIsZero_pack_pos s (e + 1008) _ he_lt hfd_lt (Or.inl he_ne0))
    (by rw [dMant_pack_pos s (e + 1008) _ he_ne0 he_lt hfd_lt, hm_eq])
    (log2_mul_pow_eq_52 (l := 10) (Nat.le_add_left _ _) hf_lt11 (by omega))
    (by omega) (by omega) (by omega)
    (by rw [rshiftRound_mul_pow]; omega)]
  have hex_nat : ((52 : Int) + ((e + 1008 : Nat) - (1075 : Int)) + 15).toNat = e := by omega
  rw [rshiftRound_mul_pow, hex_nat, Nat.add_sub_cancel]

/-! ## Float32 round-trip -/

private theorem split_bits_32 (x : Nat) (hx : x < 2 ^ 32) :
    let s := x / 2 ^ 31 % 2
    let e := x / 2 ^ 23 % 2 ^ 8
    let f := x % 2 ^ 23
    x = s * 2 ^ 31 + e * 2 ^ 23 + f ∧ s < 2 ∧ e < 2 ^ 8 ∧ f < 2 ^ 23 := by
  refine ⟨?_, Nat.mod_lt _ (by omega), Nat.mod_lt _ (by omega), Nat.mod_lt _ (by omega)⟩
  have h1 : x / 2 ^ 31 < 2 := by
    rw [Nat.div_lt_iff_lt_mul (by omega)]
    exact hx
  rw [Nat.mod_eq_of_lt h1]
  omega

theorem float32RoundTrip_proven : Float32RoundTrip := by
  intro x hx hnotnan
  have ⟨hx_eq, hs, he, hf⟩ := split_bits_32 x hx
  generalize hs_def : x / 2 ^ 31 % 2 = s at hx_eq hs
  generalize he_def : x / 2 ^ 23 % 2 ^ 8 = e at hx_eq he
  generalize hf_def : x % 2 ^ 23 = f at hx_eq hf
  have hnotnan' : ¬ (e = 255 ∧ f ≠ 0) := by
    rw [← he_def, ← hf_def]; exact hnotnan
  by_cases he255 : e = 255
  · have hf0 : f = 0 := Classical.byContradiction fun h => hnotnan' ⟨he255, h⟩
    have hw : widen32 x = s * two63 + 2047 * 2 ^ 52 + 0 := by
      unfold widen32 infBits; dsimp only; rw [hs_def, he_def, hf_def]; simp [he255, hf0]
    unfold narrow32
    rw [hw, dSign_pack s 2047 0 hs (by omega) (Nat.two_pow_pos 52),
      dExp_pack s 2047 0 (by omega) (Nat.two_pow_pos 52),
      dFrac_pack s 2047 0 (Nat.two_pow_pos 52)]
    simp only [↓reduceIte]
    rw [hx_eq, he255, hf0]
  · by_cases he0 : e = 0
    · by_cases hf0 : f = 0
      · have hw : widen32 x = s * two63 := by
          unfold widen32; dsimp only; rw [hs_def, he_def, hf_def]; simp [he0, hf0]
        rw [hw, narrow32_pack_zero s hs, hx_eq, he0, hf0, Nat.zero_mul, Nat.add_zero]
      · generalize hl_def : Nat.log2 f = l
        have hl_lo : 2 ^ l ≤ f := by rw [← hl_def]; exact pow_log2_le hf0
        have hl_hi : f < 2 ^ (l + 1) := by rw [← hl_def]; exact lt_pow_succ_log2 f
        have hl_le : l ≤ 22 := by
          rw [← hl_def]; exact Nat.le_of_lt_succ ((Nat.log2_lt hf0).mpr hf)
        have hw : widen32 x = s * two63 + (l + 874) * 2 ^ 52 + (f - 2 ^ l) * 2 ^ (52 - l) := by
          unfold widen32; dsimp only; rw [hs_def, he_def, hf_def, hl_def]; simp [he0, hf0]
        rw [hw, narrow32_pack_subnormal s l f hs hl_lo hl_hi hl_le, hx_eq, he0, Nat.zero_mul,
          Nat.add_zero]
    · have hw : widen32 x = s * two63 + (e + 896) * 2 ^ 52 + f * 2 ^ 29 := by
        unfold widen32; dsimp only; rw [hs_def, he_def, hf_def]; simp [he255, he0]
      rw [hw, narrow32_pack_normal s e f hs (by omega) (by omega) hf, hx_eq]

/-! ## Float16 round-trip -/

private theorem split_bits_16 (x : Nat) (hx : x < 2 ^ 16) :
    let s := x / 2 ^ 15 % 2
    let e := x / 2 ^ 10 % 2 ^ 5
    let f := x % 2 ^ 10
    x = s * 2 ^ 15 + e * 2 ^ 10 + f ∧ s < 2 ∧ e < 2 ^ 5 ∧ f < 2 ^ 10 := by
  refine ⟨?_, Nat.mod_lt _ (by omega), Nat.mod_lt _ (by omega), Nat.mod_lt _ (by omega)⟩
  have h1 : x / 2 ^ 15 < 2 := by
    rw [Nat.div_lt_iff_lt_mul (by omega)]
    exact hx
  rw [Nat.mod_eq_of_lt h1]
  omega

theorem float16RoundTrip_proven : Float16RoundTrip := by
  intro x hx hnotnan
  have ⟨hx_eq, hs, he, hf⟩ := split_bits_16 x hx
  generalize hs_def : x / 2 ^ 15 % 2 = s at hx_eq hs
  generalize he_def : x / 2 ^ 10 % 2 ^ 5 = e at hx_eq he
  generalize hf_def : x % 2 ^ 10 = f at hx_eq hf
  have hnotnan' : ¬ (e = 31 ∧ f ≠ 0) := by
    rw [← he_def, ← hf_def]; exact hnotnan
  by_cases he31 : e = 31
  · have hf0 : f = 0 := Classical.byContradiction fun h => hnotnan' ⟨he31, h⟩
    have hw : unpack2 x = s * two63 + 2047 * 2 ^ 52 + 0 := by
      unfold unpack2 infBits; dsimp only; rw [hs_def, he_def, hf_def]; simp [he31, hf0]
    unfold pack2
    rw [hw, dSign_pack s 2047 0 hs (by omega) (Nat.two_pow_pos 52),
      dIsZero_pack_pos s 2047 0 (by omega) (Nat.two_pow_pos 52) (Or.inl (by omega)),
      dExp_pack s 2047 0 (by omega) (Nat.two_pow_pos 52),
      dFrac_pack s 2047 0 (Nat.two_pow_pos 52)]
    simp only [Bool.false_eq_true, ↓reduceIte]
    rw [hx_eq, he31, hf0]
  · by_cases he0 : e = 0
    · by_cases hf0 : f = 0
      · have hw : unpack2 x = s * two63 := by
          unfold unpack2; dsimp only; rw [hs_def, he_def, hf_def]; simp [he0, hf0]
        rw [hw, pack2_pack_zero s hs, hx_eq, he0, hf0, Nat.zero_mul, Nat.add_zero]
      · generalize hl_def : Nat.log2 f = l
        have hl_lo : 2 ^ l ≤ f := by rw [← hl_def]; exact pow_log2_le hf0
        have hl_hi : f < 2 ^ (l + 1) := by rw [← hl_def]; exact lt_pow_succ_log2 f
        have hl_le : l ≤ 9 := by
          rw [← hl_def]; exact Nat.le_of_lt_succ ((Nat.log2_lt hf0).mpr hf)
        have hw : unpack2 x = s * two63 + (l + 999) * 2 ^ 52 + (f - 2 ^ l) * 2 ^ (52 - l) := by
          unfold unpack2; dsimp only; rw [hs_def, he_def, hf_def, hl_def]; simp [he0, hf0]
        rw [hw, pack2_pack_subnormal s l f hs hl_lo hl_hi hl_le, hx_eq, he0, Nat.zero_mul,
          Nat.add_zero]
    · have hw : unpack2 x = s * two63 + (e + 1008) * 2 ^ 52 + f * 2 ^ 42 := by
        unfold unpack2; dsimp only; rw [hs_def, he_def, hf_def]; simp [he31, he0]
      rw [hw, pack2_pack_normal s e f hs (by omega) (by omega) hf, hx_eq]

/-! ## `tobytes('F')` for 2-D views -/

private theorem rdBytes_blocks (M : Mem) (p : Int) (k w : Nat) :
    rdBytes M p (k * w) = (List.range k).flatMap fun i => rdBytes M (p + (i * w : Nat)) w := by
  induction k with
  | zero => simp [rdBytes]
  | succ k ih =>
    have hmul : (k + 1) * w = k * w + w := by rw [Nat.add_mul, Nat.one_mul]
    rw [hmul, rdBytes_add, ih, List.range_succ, List.flatMap_append, List.flatMap_singleton]

private theorem flatMap_eq_of_mem {α β : Type} (xs : List α) (f g : α → List β)
    (h : ∀ x ∈ xs, f x = g x) : xs.flatMap f = xs.flatMap g := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    simp only [List.flatMap_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem tobytesFortran2D_proven : TobytesFortran2D := by
  intro m v a b s t hsh hst hnd hit hlen hsub
  have hnn : ∀ x ∈ ([(a : Int), (b : Int)] : List Int), 0 ≤ x := by
    intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl <;> omega
  have hlen' : v.len = prod [(a : Int), (b : Int)] * v.itemsize := by
    simpa [prod, Int.mul_assoc] using hlen
  obtain ⟨M, hM, hMlen, hMrd⟩ := fortranCopy_proven m v [(a : Int), (b : Int)] [s, t]
    hsh hst (by simp) (by simp [hnd]) hnn hit hlen'
  rw [hM]
  congr 1
  let it := v.itemsize.toNat
  have hit_eq : (it : Int) = v.itemsize := Int.toNat_of_nonneg (by omega)
  have hlenM : M.length = b * (a * it) := by
    rw [hMlen, hlen]
    have : ((a : Int) * (b : Int) * v.itemsize) = ((b * (a * it) : Nat) : Int) := by
      rw [← hit_eq]
      push_cast
      ac_rfl
    rw [this, Int.toNat_natCast]
  have hself : M = rdBytes M 0 (b * (a * it)) := by
    have := rdBytes_self M 0 (b * (a * it)) (by omega)
    simpa using this.symm
  rw [hself, rdBytes_blocks M 0 b (a * it)]
  apply flatMap_eq_of_mem
  intro j hj
  rw [rdBytes_blocks M (0 + (j * (a * it) : Nat)) a it]
  apply flatMap_eq_of_mem
  intro i hi
  have hj' : j < b := List.mem_range.mp hj
  have hi' : i < a := List.mem_range.mp hi
  have hmem : [i, j] ∈ idxs [(a : Int), (b : Int)] := by
    rw [mem_idxs_cons]
    refine ⟨i, [j], rfl, by omega, ?_⟩
    rw [mem_idxs_cons]
    exact ⟨j, [], rfl, by omega, by simp [idxs]⟩
  have hread := hMrd [i, j] hmem
  have haddr_d : v.itemsize * (enc [(a : Int), (b : Int)] [i, j] : Int) =
      0 + ((j * (a * it) : Nat) : Int) + ((i * it : Nat) : Int) := by
    simp only [enc, Int.toNat_natCast, Nat.mul_zero, Nat.add_zero]
    rw [← hit_eq]
    push_cast
    rw [Int.mul_add, Int.mul_comm (it : Int) (i : Int), Int.mul_comm (it : Int) ((a : Int) * (j : Int)),
      Int.mul_comm (a : Int) (j : Int), Int.mul_assoc (j : Int) (a : Int) (it : Int)]
    omega
  have haddr_s : pathAddr m (toI [i, j]) [s, t] v.suboffsets v.buf =
      v.buf + s * (i : Int) + t * (j : Int) := by
    rw [hsub]
    simp [pathAddr, toI, adjustPtr_none, subTail]
  rw [← haddr_d, ← haddr_s]
  exact hread

end PyLean.BytesObj.Mem
