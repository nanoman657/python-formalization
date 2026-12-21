import PyLean.Binary64.OpenProps
import PyLean.Binary64.DtoaProps

/-!
Wave 9b proofs for open entries in `PyLean.Binary64`:
- `d2bSpec_proven : D2bSpec`
- Reusable Bigint `Normal` preservation, `dshift_top_bounds`, and `quorem_normal` helpers
  (preparing `dtoa-shortest-roundtrip` / `dtoa-fixed-correct`).
-/

namespace PyLean.Binary64

open F64 Bigint

/-! ## 1. `dtoa-d2b` -/

private theorem shl32_eq_mod_mul (z k : Nat) (hk0 : 0 < k) (hk1 : k < 32) :
    shl32 z (32 - k) = 2 ^ (32 - k) * (z % 2 ^ k) := by
  unfold shl32
  have hp : 2 ^ k * 2 ^ (32 - k) = 2 ^ 32 := by
    rw [← Nat.pow_add]; congr 1; omega
  have hdec := Nat.div_add_mod z (2 ^ k)
  have hmul : z * 2 ^ (32 - k) = 2 ^ 32 * (z / 2 ^ k) + (z % 2 ^ k) * 2 ^ (32 - k) := by
    calc z * 2 ^ (32 - k) = (2 ^ k * (z / 2 ^ k) + z % 2 ^ k) * 2 ^ (32 - k) := by rw [hdec]
      _ = (2 ^ k * 2 ^ (32 - k)) * (z / 2 ^ k) + (z % 2 ^ k) * 2 ^ (32 - k) := by
            rw [Nat.add_mul, Nat.mul_right_comm]
      _ = 2 ^ 32 * (z / 2 ^ k) + (z % 2 ^ k) * 2 ^ (32 - k) := by rw [hp]
  have hlt : (z % 2 ^ k) * 2 ^ (32 - k) < 2 ^ 32 := by
    rw [← hp]
    exact Nat.mul_lt_mul_of_pos_right (Nat.mod_lt z (Nat.two_pow_pos k)) (Nat.two_pow_pos (32 - k))
  rw [hmul, Nat.mul_add_mod, Nat.mod_eq_of_lt hlt, Nat.mul_comm]

private theorem limbsVal_cond_two (a b : Nat) :
    limbsVal (if b != 0 then [a, b] else [a]) = a + 2 ^ 32 * b := by
  by_cases hb : b = 0
  · simp [hb, limbsVal]
  · simp [hb, limbsVal]

private theorem bit_bounds_of_hi0bits_single (u : Nat) (h0 : 0 < u) (h1 : u < 2 ^ 32) :
    2 ^ (32 - hi0bits u - 1) ≤ u ∧ u < 2 ^ (32 - hi0bits u) := by
  obtain ⟨hk, hlo, hhi⟩ := hi0bitsSpec_proven.2 u h0 h1
  have hp : 2 ^ (32 - hi0bits u) * 2 ^ hi0bits u = 2 ^ 32 := by
    rw [← Nat.pow_add]; congr 1; omega
  have hp1 : 2 ^ (32 - hi0bits u - 1) * 2 ^ hi0bits u = 2 ^ 31 := by
    rw [← Nat.pow_add]; congr 1; omega
  have hpos : 0 < 2 ^ hi0bits u := Nat.two_pow_pos _
  exact ⟨Nat.le_of_mul_le_mul_right (by rw [hp1]; exact hlo) hpos,
    Nat.lt_of_mul_lt_mul_right (a := 2 ^ hi0bits u) (by rw [hp]; exact hhi)⟩

private theorem bit_bounds_of_hi0bits_pair (u v : Nat) (hu : u < 2 ^ 32)
    (hv0 : 0 < v) (hv1 : v < 2 ^ 32) :
    2 ^ (64 - hi0bits v - 1) ≤ u + 2 ^ 32 * v ∧ u + 2 ^ 32 * v < 2 ^ (64 - hi0bits v) := by
  obtain ⟨hk, hlo, hhi⟩ := hi0bitsSpec_proven.2 v hv0 hv1
  have hp : 2 ^ (64 - hi0bits v) * 2 ^ hi0bits v = 2 ^ 32 * 2 ^ 32 := by
    rw [← Nat.pow_add, ← Nat.pow_add]; congr 1; omega
  have hp1 : 2 ^ (64 - hi0bits v - 1) * 2 ^ hi0bits v = 2 ^ 32 * 2 ^ 31 := by
    rw [← Nat.pow_add, ← Nat.pow_add]; congr 1; omega
  have hpos : 0 < 2 ^ hi0bits v := Nat.two_pow_pos _
  have hlo' : 2 ^ 32 * 2 ^ 31 ≤ (u + 2 ^ 32 * v) * 2 ^ hi0bits v := by
    calc 2 ^ 32 * 2 ^ 31 ≤ 2 ^ 32 * (v * 2 ^ hi0bits v) := Nat.mul_le_mul_left _ hlo
      _ = (2 ^ 32 * v) * 2 ^ hi0bits v := (Nat.mul_assoc _ _ _).symm
      _ ≤ (u + 2 ^ 32 * v) * 2 ^ hi0bits v := Nat.mul_le_mul_right _ (Nat.le_add_left _ _)
  have hhi' : (u + 2 ^ 32 * v) * 2 ^ hi0bits v < 2 ^ 32 * 2 ^ 32 := by
    have hv_succ : (v + 1) * 2 ^ hi0bits v ≤ 2 ^ 32 := by
      have : (v + 1) * 2 ^ hi0bits v = v * 2 ^ hi0bits v + 2 ^ hi0bits v := by
        rw [Nat.add_mul, Nat.one_mul]
      have hdvd : 2 ^ hi0bits v ∣ 2 ^ 32 := Nat.pow_dvd_pow 2 (by omega)
      obtain ⟨q, hq⟩ := hdvd
      have hvq : v < q := Nat.lt_of_mul_lt_mul_right (by rw [Nat.mul_comm q, ← hq]; exact hhi)
      calc (v + 1) * 2 ^ hi0bits v ≤ q * 2 ^ hi0bits v := Nat.mul_le_mul_right _ hvq
        _ = 2 ^ 32 := by rw [Nat.mul_comm, ← hq]
    calc (u + 2 ^ 32 * v) * 2 ^ hi0bits v
        < (2 ^ 32 + 2 ^ 32 * v) * 2 ^ hi0bits v :=
          Nat.mul_lt_mul_of_pos_right (by omega) hpos
      _ = 2 ^ 32 * ((v + 1) * 2 ^ hi0bits v) := by
          have : 2 ^ 32 + 2 ^ 32 * v = 2 ^ 32 * (v + 1) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_comm]
          rw [this, Nat.mul_assoc]
      _ ≤ 2 ^ 32 * 2 ^ 32 := Nat.mul_le_mul_left _ hv_succ
  exact ⟨Nat.le_of_mul_le_mul_right (by rw [hp1]; exact hlo') hpos,
    Nat.lt_of_mul_lt_mul_right (by rw [hp]; exact hhi')⟩

private theorem d2b_bits_bounds_subnormal (u v : Nat) (hu0 : 0 < u) (hu1 : u < 2 ^ 32)
    (hv1 : v < 2 ^ 32) :
    let limbs := if v != 0 then [u, v] else [u]
    2 ^ (32 * limbs.length - hi0bits (limbs.getLastD 0) - 1) ≤ limbsVal limbs ∧
      limbsVal limbs < 2 ^ (32 * limbs.length - hi0bits (limbs.getLastD 0)) := by
  by_cases hv : v = 0
  · subst hv
    simpa [limbsVal] using bit_bounds_of_hi0bits_single u hu0 hu1
  · have hlast : (if v != 0 then [u, v] else [u]).getLastD 0 = v := by simp [hv]
    have hlen : (if v != 0 then [u, v] else [u]).length = 2 := by simp [hv]
    simp only [hlast, hlen, limbsVal_cond_two]
    exact bit_bounds_of_hi0bits_pair u v hu1 (by omega) hv1

theorem d2bSpec_proven : D2bSpec := by
  intro x hf hs hz
  have hf_fin : x.isFinite = true := hf
  rw [isFinite_eq] at hf
  obtain ⟨hw0, hw1, hfh⟩ := word_parts x
  simp only [hs, Bool.false_eq_true, ↓reduceIte] at hw0
  have hb := bexp_lt x
  have hfl := frac_lt x
  have hm_pos : 0 < x.mant := mant_pos_of_not_zero hz
  have hm_lt : x.mant < 2 ^ 53 := mant_lt x
  have hde : (word0 x &&& 0x7fffffff) / 2 ^ Exp_shift = x.bexp := by
    have hlt31 : word0 x < 2 ^ 31 := by omega
    have hm : (0x7fffffff : Nat) = 2 ^ 31 - 1 := by decide
    rw [hm, Nat.and_two_pow_sub_one_eq_mod, Nat.mod_eq_of_lt hlt31]
    unfold Exp_shift; omega
  have hz0 : word0 x &&& Frac_mask = x.frac / 2 ^ 32 := frac_word x
  let z := if x.bexp != 0 then x.frac / 2 ^ 32 ||| Exp_msk1 else x.frac / 2 ^ 32
  let y := x.frac % 2 ^ 32
  have hz_eq : z = if x.bexp = 0 then x.frac / 2 ^ 32 else x.frac / 2 ^ 32 + 2 ^ 20 := by
    unfold z
    by_cases hb0 : x.bexp = 0
    · simp [hb0]
    · simp only [hb0, bne_iff_ne, ne_eq, not_false_eq_true, ↓reduceIte]
      have hor := Nat.two_pow_add_eq_or_of_lt (i := 20) hfh 1
      rw [Nat.or_comm]
      have e : (Exp_msk1 : Nat) = 2 ^ 20 * 1 := rfl
      rw [e, ← hor]; omega
  have hmant_eq : x.mant = y + 2 ^ 32 * z := by
    unfold F64.mant; rw [hz_eq]
    by_cases hb0 : x.bexp = 0 <;> simp [hb0, y] <;> omega
  have hy_lt : y < 2 ^ 32 := Nat.mod_lt _ (by decide)
  have hz_lt : z < 2 ^ 21 := by rw [hz_eq]; split <;> omega
  -- Prove limbs properties: value * 2^totK = mant, odd, and subnormal bit bounds
  let p : List Nat × Nat :=
    if y != 0 then
      let (k, y') := lo0bits y
      if k != 0 then
        let x0 := y' ||| shl32 z (32 - k)
        let z' := z / 2 ^ k
        (if z' != 0 then [x0, z'] else [x0], k)
      else (if z != 0 then [y', z] else [y'], 0)
    else
      let (k, z') := lo0bits z
      ([z'], k + 32)
  have hp_spec :
      limbsVal p.1 * 2 ^ p.2 = x.mant ∧
      limbsVal p.1 % 2 = 1 ∧
      2 ^ (32 * p.1.length - hi0bits (p.1.getLastD 0) - 1) ≤ limbsVal p.1 ∧
      limbsVal p.1 < 2 ^ (32 * p.1.length - hi0bits (p.1.getLastD 0)) := by
    unfold p
    by_cases hy0 : y = 0
    · simp only [hy0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      have hz_pos : 0 < z := by omega
      have hz_lt32 : z < 2 ^ 32 := by omega
      obtain ⟨hzk, hzodd, hk32⟩ := lo0bitsSpec_proven.2 z hz_pos hz_lt32
      generalize lo0bits z = res at hzk hzodd hk32 ⊢
      obtain ⟨k, z'⟩ := res
      simp only [] at hzk hzodd hk32 ⊢
      have hz'_pos : 0 < z' := by omega
      have hz'_lt : z' < 2 ^ 32 := by
        have : z' ≤ z' * 2 ^ k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos k)
        omega
      have hval : limbsVal [z'] = z' := by simp [limbsVal]
      rw [hval]
      refine ⟨?_, hzodd, ?_⟩
      · rw [hmant_eq, hy0, Nat.zero_add, Nat.pow_add, ← Nat.mul_assoc, hzk, Nat.mul_comm]
      · simpa using bit_bounds_of_hi0bits_single z' hz'_pos hz'_lt
    · simp only [hy0, bne_iff_ne, ne_eq, not_false_eq_true, ↓reduceIte]
      obtain ⟨hyk, hyodd, hk32⟩ := lo0bitsSpec_proven.2 y (by omega) hy_lt
      generalize lo0bits y = res at hyk hyodd hk32 ⊢
      obtain ⟨k, y'⟩ := res
      simp only [] at hyk hyodd hk32 ⊢
      by_cases hk0 : k = 0
      · subst hk0
        simp only [not_true_eq_false, ↓reduceIte, Nat.pow_zero, Nat.mul_one] at hyk ⊢
        subst hyk
        refine ⟨?_, ?_, ?_⟩
        · have hv : limbsVal (if ¬z = 0 then [y, z] else [y]) = y + 2 ^ 32 * z := by
            by_cases h : z = 0 <;> simp [h, limbsVal]
          rw [hv]; exact hmant_eq.symm
        · have hv : limbsVal (if ¬z = 0 then [y, z] else [y]) = y + 2 ^ 32 * z := by
            by_cases h : z = 0 <;> simp [h, limbsVal]
          rw [hv]; omega
        · have hsub := d2b_bits_bounds_subnormal y z (by omega) hy_lt (by omega)
          simpa using hsub
      · simp only [hk0, not_false_eq_true, ↓reduceIte]
        have hk_pos : 0 < k := by omega
        have hp32 : 2 ^ (32 - k) * 2 ^ k = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
        have hy'_lt : y' < 2 ^ (32 - k) :=
          Nat.lt_of_mul_lt_mul_right (by rw [hp32, hyk]; exact hy_lt)
        have hor : y' ||| shl32 z (32 - k) = y' + 2 ^ (32 - k) * (z % 2 ^ k) := by
          rw [shl32_eq_mod_mul z k hk_pos hk32, Nat.or_comm, Nat.add_comm]
          exact (Nat.two_pow_add_eq_or_of_lt hy'_lt (z % 2 ^ k)).symm
        let x0 := y' ||| shl32 z (32 - k)
        let z' := z / 2 ^ k
        have hx0_lt : x0 < 2 ^ 32 := by
          show y' ||| shl32 z (32 - k) < 2 ^ 32
          rw [hor]
          have hmod_lt : z % 2 ^ k < 2 ^ k := Nat.mod_lt z (Nat.two_pow_pos k)
          calc y' + 2 ^ (32 - k) * (z % 2 ^ k)
              < 2 ^ (32 - k) + 2 ^ (32 - k) * (z % 2 ^ k) := by omega
            _ = 2 ^ (32 - k) * (z % 2 ^ k + 1) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_comm]
            _ ≤ 2 ^ (32 - k) * 2 ^ k := Nat.mul_le_mul_left _ hmod_lt
            _ = 2 ^ 32 := hp32
        have hx0_odd : x0 % 2 = 1 := by
          show (y' ||| shl32 z (32 - k)) % 2 = 1
          rw [hor]
          have hd2 : 2 ∣ 2 ^ (32 - k) := ⟨2 ^ (32 - k - 1), by rw [← Nat.pow_succ']; congr 1; omega⟩
          obtain ⟨q, hq⟩ := hd2
          rw [hq, Nat.mul_assoc]; omega
        have hx0_pos : 0 < x0 := by omega
        have hz'_lt : z' < 2 ^ 32 := by
          have : z' ≤ z := Nat.div_le_self z _
          omega
        have hval_eq : limbsVal (if ¬z / 2 ^ k = 0 then [x0, z'] else [x0]) = x0 + 2 ^ 32 * z' := by
          by_cases h : z / 2 ^ k = 0 <;> simp [h, z', limbsVal]
        have hprod : (x0 + 2 ^ 32 * z') * 2 ^ k = x.mant := by
          rw [hmant_eq]
          show ((y' ||| shl32 z (32 - k)) + 2 ^ 32 * (z / 2 ^ k)) * 2 ^ k = y + 2 ^ 32 * z
          rw [hor]
          have hdec := Nat.div_add_mod z (2 ^ k)
          calc (y' + 2 ^ (32 - k) * (z % 2 ^ k) + 2 ^ 32 * (z / 2 ^ k)) * 2 ^ k
              = y' * 2 ^ k + (2 ^ (32 - k) * 2 ^ k) * (z % 2 ^ k) + 2 ^ 32 * (2 ^ k * (z / 2 ^ k)) := by
                rw [Nat.add_mul, Nat.add_mul, Nat.mul_right_comm _ (z % 2 ^ k),
                  Nat.mul_assoc (2 ^ 32), Nat.mul_comm (z / 2 ^ k)]
            _ = y + 2 ^ 32 * (2 ^ k * (z / 2 ^ k) + z % 2 ^ k) := by
                rw [hyk, hp32, Nat.mul_add]; omega
            _ = y + 2 ^ 32 * z := by rw [hdec]
        refine ⟨by rw [hval_eq]; exact hprod, by rw [hval_eq]; omega, ?_⟩
        simpa [x0, z'] using d2b_bits_bounds_subnormal x0 z' hx0_pos hx0_lt hz'_lt
  obtain ⟨hval_mul, hodd, hsub_lo, hsub_hi⟩ := hp_spec
  have hd2b_eq : d2b x =
      if x.bexp != 0 then
        ({ x := p.1 }, (x.bexp : Int) - Bias - (P - 1) + p.2, P - p.2)
      else
        ({ x := p.1 }, (x.bexp : Int) - Bias - (P - 1) + 1 + p.2,
          32 * p.1.length - hi0bits (p.1.getLastD 0)) := by
    unfold d2b
    simp only [hz0, hde, hw1]
    rfl
  rw [hd2b_eq]
  have hval_rat : ∀ e : Int, e = x.lsbExp + (p.2 : Int) →
      (limbsVal p.1 : Rat) * pw e = x.toRat := by
    intro e he
    rw [toRat_of_finite hf_fin, hs]
    simp only [Bool.false_eq_true, ↓reduceIte]
    rw [he, show x.lsbExp + (p.2 : Int) = (p.2 : Int) + x.lsbExp by omega, pw_add,
      ← Rat.mul_assoc, pw_natCast, ← Rat.natCast_mul, hval_mul]
  by_cases hb0 : x.bexp = 0
  · simp only [hb0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    refine ⟨hval_rat _ (by unfold F64.lsbExp Bias P; simp [hb0]), hodd, hsub_lo, hsub_hi⟩
  · simp only [hb0, bne_iff_ne, ne_eq, not_false_eq_true, ↓reduceIte]
    have hm_norm : 2 ^ 52 ≤ x.mant := by unfold F64.mant; simp [hb0]
    have hb_pos : 0 < limbsVal p.1 := by omega
    have hk_le : p.2 ≤ 52 := by
      have : 2 ^ p.2 ≤ limbsVal p.1 * 2 ^ p.2 := Nat.le_mul_of_pos_left _ hb_pos
      have : 2 ^ p.2 < 2 ^ 53 := by omega
      have := (Nat.pow_lt_pow_iff_right (a := 2) (by omega)).1 this
      omega
    have hlo : 2 ^ (P - p.2 - 1) ≤ limbsVal p.1 := by
      have hp : 2 ^ (P - p.2 - 1) * 2 ^ p.2 = 2 ^ 52 := by
        rw [← Nat.pow_add]; congr 1; unfold P; omega
      exact Nat.le_of_mul_le_mul_right (by omega) (Nat.two_pow_pos p.2)
    have hhi : limbsVal p.1 < 2 ^ (P - p.2) := by
      have hp : 2 ^ (P - p.2) * 2 ^ p.2 = 2 ^ 53 := by
        rw [← Nat.pow_add]; congr 1; unfold P; omega
      exact Nat.lt_of_mul_lt_mul_right (a := 2 ^ p.2) (by omega)
    refine ⟨hval_rat _ (by unfold F64.lsbExp Bias P; omega), hodd, hlo, hhi⟩

/-! ## 2. Bigint `Normal` preservation, `dshift` top-limb bounds, and `quorem` -/

private theorem getLastD_singleton' (a d : Nat) : [a].getLastD d = a := rfl

private theorem mem_of_mem_dropWhile' {p : Nat → Bool} {l : List Nat} {x : Nat}
    (hx : x ∈ l.dropWhile p) : x ∈ l := by
  induction l with
  | nil => exact hx
  | cons a as ih =>
    simp only [List.dropWhile_cons] at hx
    split at hx
    · exact List.mem_cons_of_mem _ (ih hx)
    · exact hx

private theorem head_dropWhile_false {p : Nat → Bool} {l : List Nat} {t : Nat} {ts : List Nat}
    (h : l.dropWhile p = t :: ts) : p t = false := by
  induction l with
  | nil => simp at h
  | cons a as ih =>
    simp only [List.dropWhile_cons] at h
    split at h
    · exact ih h
    · rename_i hp
      simp only [List.cons.injEq] at h
      rw [← h.1]
      cases hc : p a <;> simp_all

private theorem normal_i2b {n : Nat} (hn : n < 2 ^ 32) : Normal (i2b n) :=
  ⟨fun d hd => by simp [i2b] at hd; omega, by simp [i2b], Or.inl rfl⟩

private theorem limbsVal_pos_of_normal_top {b : Bigint} (hb : Normal b) (h : b.val ≠ 0) :
    0 < b.top ∧ b.top < 2 ^ 32 := by
  have hmem : b.top ∈ b.x := by
    unfold Bigint.top
    cases hr : b.x.reverse with
    | nil => exact absurd (List.reverse_eq_nil_iff.1 hr) hb.ne
    | cons t ts =>
      have hx : b.x = (t :: ts).reverse := by rw [← hr]; simp
      rw [hx, List.getLastD_eq_getLast?]; simp
  have hlt : b.top < 2 ^ 32 := hb.limbs b.top hmem
  have hpos : 0 < b.top := by
    rcases hb.top with h1 | h1
    · cases hx : b.x with
      | nil => exact absurd hx hb.ne
      | cons d ds =>
        have hds : ds = [] := List.length_eq_zero_iff.1 (by
          simp only [Bigint.wds, hx, List.length_cons] at h1; omega)
        subst hds
        unfold Bigint.top; simp only [hx, getLastD_singleton']
        unfold Bigint.val at h; simp [hx, limbsVal] at h; omega
    · omega
  exact ⟨hpos, hlt⟩

private theorem limbsVal_lt_top_succ (x : List Nat) (hl : Limbs32 x) (hne : x ≠ []) :
    limbsVal x < (x.getLastD 0 + 1) * 2 ^ (32 * (x.length - 1)) ∧
      x.getLastD 0 * 2 ^ (32 * (x.length - 1)) ≤ limbsVal x := by
  induction x with
  | nil => exact absurd rfl hne
  | cons d ds ih =>
    cases ds with
    | nil =>
      simp only [getLastD_singleton', List.length_cons, List.length_nil, Nat.add_sub_cancel,
        Nat.mul_zero, Nat.pow_zero, Nat.mul_one, limbsVal_cons, limbsVal_nil, Nat.add_zero]
      have hd : d < 2 ^ 32 := hl d (by simp)
      omega
    | cons e es =>
      have hlast : (d :: e :: es).getLastD 0 = (e :: es).getLastD 0 := by
        simp [List.getLastD_eq_getLast?]
      have hd : d < 2 ^ 32 := hl d (by simp)
      have hds : Limbs32 (e :: es) := fun a ha => hl a (by simp [ha])
      obtain ⟨hhi, hlo⟩ := ih hds (by simp)
      have hpow : 2 ^ (32 * (es.length + 1)) = 2 ^ 32 * 2 ^ (32 * es.length) := by
        rw [Nat.mul_add, Nat.pow_add, Nat.mul_comm]
      rw [hlast]
      simp only [List.length_cons, Nat.add_sub_cancel, limbsVal_cons, hpow]
      constructor
      · have h1 : limbsVal (e :: es) + 1 ≤ ((e :: es).getLastD 0 + 1) * 2 ^ (32 * es.length) := by
          simp only [List.length_cons, Nat.add_sub_cancel] at hhi; exact hhi
        calc d + 2 ^ 32 * limbsVal (e :: es)
            < 2 ^ 32 + 2 ^ 32 * limbsVal (e :: es) := by omega
          _ = 2 ^ 32 * (limbsVal (e :: es) + 1) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_comm]
          _ ≤ 2 ^ 32 * (((e :: es).getLastD 0 + 1) * 2 ^ (32 * es.length)) :=
              Nat.mul_le_mul_left _ h1
          _ = ((e :: es).getLastD 0 + 1) * (2 ^ 32 * 2 ^ (32 * es.length)) := by
              rw [Nat.mul_left_comm]
      · simp only [List.length_cons, Nat.add_sub_cancel] at hlo
        calc (e :: es).getLastD 0 * (2 ^ 32 * 2 ^ (32 * es.length))
            = 2 ^ 32 * ((e :: es).getLastD 0 * 2 ^ (32 * es.length)) := by rw [Nat.mul_left_comm]
          _ ≤ 2 ^ 32 * limbsVal (e :: es) := Nat.mul_le_mul_left _ hlo
          _ ≤ d + 2 ^ 32 * limbsVal (e :: es) := Nat.le_add_left _ _

private theorem multaddLoop_limbs32 {m : Nat} (hm : m < 2 ^ 32) : ∀ (x : List Nat) (c : Nat),
    Limbs32 x → c < 2 ^ 32 → Limbs32 (multaddLoop m x c) := by
  intro x
  induction x with
  | nil =>
    intro c _ hc d hd
    unfold multaddLoop at hd
    by_cases h0 : c = 0 <;> simp [h0] at hd
    omega
  | cons a as ih =>
    intro c hl hc d hd
    have ha : a < 2 ^ 32 := hl a (by simp)
    have has : Limbs32 as := fun t ht => hl t (by simp [ht])
    have hy_lt : a * m + c < 2 ^ 64 := by
      have h1 : a * m ≤ (2 ^ 32 - 1) * (2 ^ 32 - 1) := Nat.mul_le_mul (by omega) (by omega)
      omega
    unfold multaddLoop at hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | hd
    · exact Nat.mod_lt _ (by decide)
    · exact ih _ has (by omega) d hd

private theorem multaddLoop_ne {m : Nat} : ∀ (x : List Nat) (c : Nat), x ≠ [] →
    multaddLoop m x c ≠ [] := by
  intro x c hne
  cases x with
  | nil => exact absurd rfl hne
  | cons a as => simp [multaddLoop]

private theorem multaddLoop_top_ne {m : Nat} (hm : 0 < m) : ∀ (x : List Nat) (c : Nat),
    x ≠ [] → x.getLastD 0 ≠ 0 → (multaddLoop m x c).getLastD 0 ≠ 0 := by
  intro x
  induction x with
  | nil => intro c h; exact absurd rfl h
  | cons a as ih =>
    intro c _ htop
    cases as with
    | nil =>
      rw [getLastD_singleton'] at htop
      simp only [multaddLoop]
      by_cases hq : (a * m + c) / 2 ^ 32 = 0
      · simp only [hq, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, getLastD_singleton']
        have : 0 < a * m := Nat.mul_pos (by omega) hm
        omega
      · simp [hq]
    | cons b bs =>
      have hlast : (a :: b :: bs).getLastD 0 = (b :: bs).getLastD 0 := by
        simp [List.getLastD_eq_getLast?]
      rw [hlast] at htop
      have hrec := ih ((a * m + c) / 2 ^ 32) (by simp) htop
      have hne' := multaddLoop_ne (m := m) (b :: bs) ((a * m + c) / 2 ^ 32) (by simp)
      cases hml : multaddLoop m (b :: bs) ((a * m + c) / 2 ^ 32) with
      | nil => exact absurd hml hne'
      | cons t ts =>
        rw [hml] at hrec
        have : ((a * m + c) % 2 ^ 32 :: t :: ts).getLastD 0 = (t :: ts).getLastD 0 := by
          simp [List.getLastD_eq_getLast?]
        change ((a * m + c) % 2 ^ 32 :: multaddLoop m (b :: bs) ((a * m + c) / 2 ^ 32)).getLastD 0 ≠ 0
        rw [hml, this]; exact hrec

private theorem multadd_normal {b : Bigint} {m a : Nat} (hb : Normal b)
    (hm0 : 0 < m) (hm1 : m < 2 ^ 32) (ha : a < 2 ^ 32) : Normal (multadd b m a) := by
  refine ⟨multaddLoop_limbs32 hm1 b.x a hb.limbs ha, multaddLoop_ne b.x a hb.ne, ?_⟩
  rcases hb.top with h1 | h1
  · cases hx : b.x with
    | nil => exact absurd hx hb.ne
    | cons d ds =>
      have hds : ds = [] := List.length_eq_zero_iff.1 (by
        simp only [Bigint.wds, hx, List.length_cons] at h1; omega)
      subst hds
      by_cases hd0 : d = 0
      · subst hd0
        simp only [multadd, multaddLoop, hx, Bigint.wds, Bigint.top, Nat.zero_mul, Nat.zero_add]
        have hq : a / 2 ^ 32 = 0 := by omega
        simp [hq]
      · right; exact multaddLoop_top_ne hm0 b.x a hb.ne (by simp [hx, hd0])
  · right; exact multaddLoop_top_ne hm0 b.x a hb.ne h1

private theorem limbs32_trimHigh {x : List Nat} (hl : Limbs32 x) : Limbs32 (trimHigh x) := by
  intro d hd
  unfold trimHigh at hd
  have h1 := List.mem_reverse.1 hd
  have h2 := mem_of_mem_dropWhile' h1
  exact hl d (List.mem_reverse.1 h2)

private theorem trimHigh_top_ne {x : List Nat} (hne : trimHigh x ≠ []) : (trimHigh x).getLastD 0 ≠ 0 := by
  unfold trimHigh at hne ⊢
  cases hr : x.reverse.dropWhile (· == 0) with
  | nil => simp [hr] at hne
  | cons t ts =>
    have ht : (t == 0) = false := head_dropWhile_false (p := (· == 0)) hr
    have hlast : (t :: ts).reverse.getLastD 0 = t := by simp [List.getLastD_eq_getLast?]
    rw [hlast]; simpa using ht

private theorem trimHigh_normal {x : List Nat} (hl : Limbs32 x) (hv : limbsVal x ≠ 0) :
    Normal { x := trimHigh x } := by
  have hne : trimHigh x ≠ [] := by
    intro h
    have := trimHigh_val x
    rw [h] at this; simp [limbsVal] at this; exact hv this.symm
  exact ⟨limbs32_trimHigh hl, hne, Or.inr (trimHigh_top_ne hne)⟩

private theorem multInner_limbs32 {y : Nat} (hy : y < 2 ^ 32) : ∀ (as cs : List Nat) (c : Nat),
    Limbs32 as → Limbs32 cs → c < 2 ^ 32 → Limbs32 (multInner y as cs c) := by
  intro as
  induction as with
  | nil =>
    intro cs c _ hcs hc d hd
    cases cs with
    | nil => simp [multInner] at hd
    | cons c0 cs0 =>
      simp only [multInner, List.mem_cons] at hd
      rcases hd with rfl | hd
      · exact hc
      · exact hcs d (List.mem_cons_of_mem _ hd)
  | cons a as ih =>
    intro cs c has hcs hc d hd
    cases cs with
    | nil => simp [multInner] at hd
    | cons c0 cs0 =>
      have ha : a < 2 ^ 32 := has a (by simp)
      have hc0 : c0 < 2 ^ 32 := hcs c0 (by simp)
      have hz : a * y + c0 + c < 2 ^ 64 := by
        have h1 : a * y ≤ (2 ^ 32 - 1) * (2 ^ 32 - 1) := Nat.mul_le_mul (by omega) (by omega)
        omega
      simp only [multInner, List.mem_cons] at hd
      rcases hd with rfl | hd
      · exact Nat.mod_lt _ (by decide)
      · exact ih cs0 _ (fun t ht => has t (by simp [ht])) (fun t ht => hcs t (by simp [ht]))
          (by omega) d hd

private theorem multOuter_limbs32 {xa : List Nat} (hxa : Limbs32 xa) : ∀ (ys xc : List Nat),
    Limbs32 ys → Limbs32 xc → Limbs32 (multOuter xa ys xc) := by
  intro ys
  induction ys with
  | nil => intro xc _ hxc; exact hxc
  | cons y ys ih =>
    intro xc hys hxc d hd
    have hy : y < 2 ^ 32 := hys y (by simp)
    have hstep : Limbs32 (if y != 0 then multInner y xa xc 0 else xc) := by
      by_cases hy0 : y = 0
      · simp [hy0, hxc]
      · simp only [hy0, bne_iff_ne, ne_eq, not_false_eq_true, ↓reduceIte]
        exact multInner_limbs32 hy xa xc 0 hxa hxc (by decide)
    unfold multOuter at hd
    cases hm : (if y != 0 then multInner y xa xc 0 else xc) with
    | nil => simp only [hm] at hd; cases hd
    | cons c cs =>
      rw [hm] at hd hstep
      simp only [List.mem_cons] at hd
      rcases hd with rfl | hd
      · exact hstep d (by simp)
      · exact ih cs (fun t ht => hys t (by simp [ht])) (fun t ht => hstep t (by simp [ht])) d hd

private theorem mult_normal {a b : Bigint} (ha : Normal a) (hb : Normal b)
    (ha0 : a.val ≠ 0) (hb0 : b.val ≠ 0) : Normal (mult a b) := by
  have haz : a.isZero = false := by
    cases hc : a.isZero
    · rfl
    · exact absurd (isZero_val hc) ha0
  have hbz : b.isZero = false := by
    cases hc : b.isZero
    · rfl
    · exact absurd (isZero_val hc) hb0
  have hprod : a.val * b.val ≠ 0 := Nat.mul_ne_zero ha0 hb0
  have hrep : Limbs32 (List.replicate (a.wds + b.wds) 0) := by
    intro d hd; have := List.eq_of_mem_replicate hd; omega
  have hval := multValue_proven a b
  unfold mult
  simp only [haz, hbz, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  by_cases hlt : a.wds < b.wds
  · simp only [hlt, ↓reduceIte]
    apply trimHigh_normal
    · exact multOuter_limbs32 hb.limbs a.x _ ha.limbs (by simpa [Nat.add_comm] using hrep)
    · have hv : (mult a b).val = a.val * b.val := hval
      unfold mult at hv; simp [haz, hbz, hlt, Bigint.val, trimHigh_val] at hv
      rw [hv]; exact hprod
  · simp only [hlt, ↓reduceIte]
    apply trimHigh_normal
    · exact multOuter_limbs32 ha.limbs b.x _ hb.limbs hrep
    · have hv : (mult a b).val = a.val * b.val := hval
      unfold mult at hv; simp [haz, hbz, hlt, Bigint.val, trimHigh_val] at hv
      rw [hv]; exact hprod

private theorem p5s_normal : ∀ i, i < 8 → Normal (p5s[i]!) ∧ (p5s[i]!).val ≠ 0 := by
  have hfold : ∀ (n : Nat) (acc : Array Bigint),
      0 < acc.size →
      (∀ b ∈ acc.toList, Normal b ∧ b.val ≠ 0) →
      ∀ b ∈ ((List.range n).foldl (fun acc _ => let p := acc.back!; acc.push (mult p p)) acc).toList,
        Normal b ∧ b.val ≠ 0 := by
    intro n
    induction n with
    | zero => intro acc _ hall; simpa using hall
    | succ n ih =>
      intro acc hsz hall
      rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]
      let res := (List.range n).foldl (fun acc _ => let p := acc.back!; acc.push (mult p p)) acc
      have hres_all := ih acc hsz hall
      have hres_sz : 0 < res.size := by
        have hgrow : ∀ (m : Nat) (a : Array Bigint),
            a.size ≤ ((List.range m).foldl (fun acc _ => acc.push (mult acc.back! acc.back!)) a).size := by
          intro m
          induction m with
          | zero => intro a; simp
          | succ m ihm =>
            intro a; rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]
            have h1 := ihm a
            rw [Array.size_push]
            omega
        exact Nat.lt_of_lt_of_le hsz (hgrow n acc)
      have hback_mem : res.back! ∈ res.toList := by
        have h1 : res.back! = res[res.size - 1]'(by omega) := by
          simp [Array.back!, show res.size - 1 < res.size by omega]
        rw [h1]; exact Array.mem_toList_iff.2 (Array.getElem_mem _)
      obtain ⟨hbn, hbv⟩ := hres_all res.back! hback_mem
      have hpn := mult_normal hbn hbn hbv hbv
      have hpv : (mult res.back! res.back!).val ≠ 0 := by rw [multValue_proven]; exact Nat.mul_ne_zero hbv hbv
      intro b hb
      rw [Array.toList_push, List.mem_append, List.mem_singleton] at hb
      rcases hb with hb | rfl
      · exact hres_all b hb
      · exact ⟨hpn, hpv⟩
  have hall : ∀ b ∈ p5s.toList, Normal b ∧ b.val ≠ 0 := by
    unfold p5s
    exact hfold 7 #[i2b 625] (by simp) (fun b hb => by
      simp at hb; subst hb; exact ⟨normal_i2b (by decide), by decide⟩)
  intro i hi
  have hsz : p5s.size = 8 := by decide
  have hget : p5s[i]! = p5s[i]'(by omega) := by
    simp [show i < p5s.size by omega]
  rw [hget]
  exact hall _ (Array.mem_toList_iff.2 (Array.getElem_mem _))

private theorem pow5Loop_normal : ∀ (fuel i k : Nat) (b : Bigint),
    i + fuel ≤ 8 → Normal b → b.val ≠ 0 → Normal (pow5Loop fuel i k b) := by
  intro fuel
  induction fuel with
  | zero => intro i k b _ hn _; exact hn
  | succ f ih =>
    intro i k b hi hn hv
    unfold pow5Loop
    have hstep : Normal (if k &&& 1 != 0 then mult b (p5s[i]!) else b) ∧
        (if k &&& 1 != 0 then mult b (p5s[i]!) else b).val ≠ 0 := by
      by_cases h1 : (k &&& 1 != 0) = true
      · simp only [h1, ↓reduceIte]
        obtain ⟨hpn, hpv⟩ := p5s_normal i (by omega)
        exact ⟨mult_normal hn hpn hv hpv, by rw [multValue_proven]; exact Nat.mul_ne_zero hv hpv⟩
      · simp only [h1, Bool.false_eq_true, ↓reduceIte]; exact ⟨hn, hv⟩
    by_cases h2 : (k / 2 == 0) = true
    · simp only [h2, ↓reduceIte]; exact hstep.1
    · simp only [h2, Bool.false_eq_true, ↓reduceIte]
      exact ih (i + 1) (k / 2) _ (by omega) hstep.1 hstep.2

private theorem pow5mult_normal {b : Bigint} {k : Nat} (hb : Normal b) (hv : b.val ≠ 0) :
    Normal (pow5mult b k) := by
  unfold pow5mult
  have hstep : Normal (if k &&& 3 != 0 then multadd b ([5, 25, 125].getD ((k &&& 3) - 1) 0) 0 else b) ∧
      (if k &&& 3 != 0 then multadd b ([5, 25, 125].getD ((k &&& 3) - 1) 0) 0 else b).val ≠ 0 := by
    have hlt : k &&& 3 < 4 := by
      rw [show (3 : Nat) = 2 ^ 2 - 1 from rfl, Nat.and_two_pow_sub_one_eq_mod]
      exact Nat.mod_lt _ (by omega)
    generalize k &&& 3 = r at hlt ⊢
    match r, hlt with
    | 0, _ => exact ⟨hb, hv⟩
    | 1, _ =>
      exact ⟨multadd_normal hb (by decide) (by decide) (by decide), by simp [multadd_val]; omega⟩
    | 2, _ =>
      exact ⟨multadd_normal hb (by decide) (by decide) (by decide), by simp [multadd_val]; omega⟩
    | 3, _ =>
      exact ⟨multadd_normal hb (by decide) (by decide) (by decide), by simp [multadd_val]; omega⟩
  by_cases h2 : (k / 4 == 0) = true
  · simp only [h2, ↓reduceIte]; exact hstep.1
  · simp only [h2, Bool.false_eq_true, ↓reduceIte]
    exact pow5Loop_normal 8 0 (k / 4) _ (by omega) hstep.1 hstep.2

private theorem lshiftLoop_spec {k : Nat} (hk0 : 0 < k) (hk1 : k < 32) :
    ∀ (x : List Nat) (z : Nat), Limbs32 x → x ≠ [] → z < 2 ^ k →
      Limbs32 (lshiftLoop k x z) ∧
      lshiftLoop k x z ≠ [] ∧
      (x.getLastD 0 ≠ 0 →
        (lshiftLoop k x z).getLastD 0 =
          if x.getLastD 0 / 2 ^ (32 - k) ≠ 0 then x.getLastD 0 / 2 ^ (32 - k)
          else shl32 (x.getLastD 0) k + (if x.length = 1 then z else (x.getD (x.length - 2) 0) / 2 ^ (32 - k))) := by
  intro x
  induction x with
  | nil => intro z _ hne _; exact absurd rfl hne
  | cons d ds ih =>
    intro z hl _ hz
    have hd : d < 2 ^ 32 := hl d (by simp)
    have hp : 2 ^ k * 2 ^ (32 - k) = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
    have hq_lt : d / 2 ^ (32 - k) < 2 ^ k := Nat.div_lt_of_lt_mul (by rw [Nat.mul_comm, hp]; exact hd)
    have hsh_eq : shl32 d k = 2 ^ k * (d % 2 ^ (32 - k)) := by
      have := shl32_eq_mod_mul d (32 - k) (by omega) (by omega)
      simpa [show 32 - (32 - k) = k by omega] using this
    have hor : shl32 d k ||| z = shl32 d k + z := by
      rw [hsh_eq]
      exact (Nat.two_pow_add_eq_or_of_lt hz (d % 2 ^ (32 - k))).symm
    have hhead_lt : shl32 d k + z < 2 ^ 32 := by
      rw [hsh_eq]
      have hrm : d % 2 ^ (32 - k) < 2 ^ (32 - k) := Nat.mod_lt _ (Nat.two_pow_pos _)
      calc 2 ^ k * (d % 2 ^ (32 - k)) + z
          < 2 ^ k * (d % 2 ^ (32 - k)) + 2 ^ k := by omega
        _ = 2 ^ k * (d % 2 ^ (32 - k) + 1) := by rw [Nat.mul_add, Nat.mul_one]
        _ ≤ 2 ^ k * 2 ^ (32 - k) := Nat.mul_le_mul_left _ hrm
        _ = 2 ^ 32 := hp
    cases ds with
    | nil =>
      refine ⟨?_, by simp [lshiftLoop], ?_⟩
      · intro a ha
        simp only [lshiftLoop, hor] at ha
        have h2k : 2 ^ k < 2 ^ 32 := Nat.pow_lt_pow_right (by omega) hk1
        by_cases hq0 : d / 2 ^ (32 - k) = 0
        · simp [hq0] at ha; omega
        · simp [hq0] at ha; rcases ha with rfl | rfl <;> omega
      · intro _
        simp only [lshiftLoop, getLastD_singleton', List.length_singleton, ↓reduceIte, hor]
        by_cases hq0 : d / 2 ^ (32 - k) = 0 <;> simp [hq0]
    | cons e es =>
      have hds : Limbs32 (e :: es) := fun a ha => hl a (by simp [ha])
      obtain ⟨hl', hne', htop'⟩ := ih (d / 2 ^ (32 - k)) hds (by simp) hq_lt
      refine ⟨?_, by simp [lshiftLoop], ?_⟩
      · intro a ha
        rw [lshiftLoop] at ha
        simp only [hor, List.mem_cons] at ha
        rcases ha with rfl | ha
        · exact hhead_lt
        · exact hl' a ha
      · intro htop
        have hlast_eq : (d :: e :: es).getLastD 0 = (e :: es).getLastD 0 := by
          simp [List.getLastD_eq_getLast?]
        rw [hlast_eq] at htop ⊢
        have htop_res := htop' htop
        unfold lshiftLoop
        cases hm : lshiftLoop k (e :: es) (d / 2 ^ (32 - k)) with
        | nil => exact absurd hm hne'
        | cons t ts =>
          rw [hm] at htop_res
          have : ((shl32 d k ||| z) :: t :: ts).getLastD 0 = (t :: ts).getLastD 0 := by
            simp [List.getLastD_eq_getLast?]
          rw [this, htop_res]
          by_cases he : es = []
          · subst he; simp
          · cases es with
            | nil => exact absurd rfl he
            | cons f fs =>
              simp only [List.length_cons,
                show fs.length + 1 + 1 + 1 - 2 = fs.length + 1 by omega,
                show fs.length + 1 + 1 - 2 = fs.length by omega]
              rfl

private theorem getLastD_append_ne {l r : List Nat} {d : Nat} (hr : r ≠ []) :
    (l ++ r).getLastD d = r.getLastD d := by
  simp only [List.getLastD_eq_getLast?, ← List.head?_reverse, List.reverse_append]
  cases hrev : r.reverse with
  | nil => exact absurd (List.reverse_eq_nil_iff.1 hrev) hr
  | cons a as => rfl

private theorem lshift_normal {b : Bigint} {k : Nat} (hb : Normal b) (hv : b.val ≠ 0) :
    Normal (lshift b k) := by
  unfold lshift
  by_cases hc : (k == 0 || b.isZero) = true
  · simp only [hc, ↓reduceIte]; exact hb
  · have hc' : (k == 0 || b.isZero) = false := by simpa using hc
    simp only [hc', Bool.false_eq_true, ↓reduceIte]
    have hlow : Limbs32 (List.replicate (k / 32) 0) := by
      intro d hd; have := List.eq_of_mem_replicate hd; omega
    have htop_pos := (limbsVal_pos_of_normal_top hb hv).1
    by_cases hr : k % 32 = 0
    · simp only [hr, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      refine ⟨fun d hd => ?_, by simp [hb.ne], Or.inr ?_⟩
      · rcases List.mem_append.1 hd with hd | hd
        · exact hlow d hd
        · exact hb.limbs d hd
      · unfold Bigint.top
        rw [getLastD_append_ne hb.ne]
        exact Nat.ne_of_gt htop_pos
    · have hk0 : 0 < k % 32 := by omega
      have hk1 : k % 32 < 32 := Nat.mod_lt _ (by omega)
      obtain ⟨hl', hne', htop'⟩ := lshiftLoop_spec hk0 hk1 b.x 0 hb.limbs hb.ne (Nat.two_pow_pos _)
      have hr' : (k % 32 != 0) = true := by simp [hr]
      simp only [hr', ↓reduceIte]
      refine ⟨fun d hd => ?_, by simp [hne'], Or.inr ?_⟩
      · rcases List.mem_append.1 hd with hd | hd
        · exact hlow d hd
        · exact hl' d hd
      · unfold Bigint.top
        rw [getLastD_append_ne hne', htop' (Nat.ne_of_gt htop_pos)]
        by_cases hq0 : b.top / 2 ^ (32 - k % 32) = 0
        · simp only [show b.x.getLastD 0 = b.top from rfl, hq0, ne_eq, not_true_eq_false, ↓reduceIte]
          have htop_lt : b.top < 2 ^ (32 - k % 32) :=
            Nat.lt_of_div_eq_zero (Nat.two_pow_pos _) hq0
          have hsh_eq : shl32 b.top (k % 32) = b.top * 2 ^ (k % 32) := by
            unfold shl32
            apply Nat.mod_eq_of_lt
            have hp : 2 ^ (32 - k % 32) * 2 ^ (k % 32) = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
            rw [← hp]
            exact Nat.mul_lt_mul_of_pos_right htop_lt (Nat.two_pow_pos _)
          have hpos' : 0 < b.top * 2 ^ (k % 32) := Nat.mul_pos htop_pos (Nat.two_pow_pos _)
          rw [hsh_eq]
          exact Nat.ne_of_gt (Nat.lt_of_lt_of_le hpos' (Nat.le_add_right _ _))
        · simp only [show b.x.getLastD 0 = b.top from rfl, hq0, ne_eq, not_false_eq_true, ↓reduceIte]

private theorem dshift_top_bounds {S : Bigint} {s2 : Int} (hS : Normal S) (hv : S.val ≠ 0)
    (hs2 : 0 ≤ s2) :
    let S1 := lshift S (s2 + dshift S s2).toNat
    2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 := by
  obtain ⟨htop_pos, htop_lt⟩ := limbsVal_pos_of_normal_top hS hv
  obtain ⟨hh_lt, hh_lo, hh_hi⟩ := hi0bitsSpec_proven.2 S.top htop_pos htop_lt
  obtain ⟨hi_lt, hmod⟩ := dshiftSpec_proven S s2
  rw [Int.max_eq_left hs2] at hmod
  let k := (s2 + dshift S s2).toNat
  have hk_eq : (k : Int) = s2 + dshift S s2 := by omega
  have hS_nz : S.isZero = false := by
    cases hc : S.isZero
    · rfl
    · exact absurd (isZero_val hc) hv
  have hk_mod : (k % 32 + 4) % 32 = hi0bits S.top % 32 := by omega
  have hrem_cases : (4 ≤ hi0bits S.top ∧ k % 32 = hi0bits S.top - 4) ∨
      (hi0bits S.top < 4 ∧ k % 32 = hi0bits S.top + 28) := by omega
  show 2 ^ 27 ≤ (lshift S k).top ∧ (lshift S k).top < 2 ^ 28
  unfold lshift
  by_cases hk0 : k = 0
  · simp only [hk0, beq_self_eq_true, Bool.true_or, ↓reduceIte]
    have h4 : hi0bits S.top = 4 := by omega
    rw [h4] at hh_lo hh_hi
    have : 2 ^ 27 * 2 ^ 4 = 2 ^ 31 := rfl
    have : 2 ^ 28 * 2 ^ 4 = 2 ^ 32 := rfl
    omega
  · have hcond : (k == 0 || S.isZero) = false := by simp [hk0, hS_nz]
    simp only [hcond, Bool.false_eq_true, ↓reduceIte]
    rcases hrem_cases with ⟨hge4, hkm⟩ | ⟨hlt4, hkm⟩
    · by_cases hkm0 : k % 32 = 0
      · have hh4 : hi0bits S.top = 4 := by omega
        simp only [hkm0, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
        unfold Bigint.top
        rw [getLastD_append_ne hS.ne]
        rw [hh4] at hh_lo hh_hi
        have : 2 ^ 27 * 2 ^ 4 = 2 ^ 31 := rfl
        have : 2 ^ 28 * 2 ^ 4 = 2 ^ 32 := rfl
        change 2 ^ 27 ≤ S.top ∧ S.top < 2 ^ 28
        omega
      · have hr_pos : 0 < k % 32 := by omega
        have hr_lt : k % 32 < 32 := by omega
        obtain ⟨_, hne', htop'⟩ := lshiftLoop_spec hr_pos hr_lt S.x 0 hS.limbs hS.ne (Nat.two_pow_pos _)
        simp only [show (k % 32 != 0) = true by simp [hkm0], ↓reduceIte]
        unfold Bigint.top
        rw [getLastD_append_ne hne', htop' (Nat.ne_of_gt htop_pos)]
        have hp4 : 2 ^ (k % 32) * 2 ^ 4 = 2 ^ hi0bits S.top := by rw [← Nat.pow_add]; congr 1; omega
        have hmul_lo : 2 ^ 27 ≤ S.top * 2 ^ (k % 32) := by
          apply Nat.le_of_mul_le_mul_right (c := 2 ^ 4)
          · calc 2 ^ 27 * 2 ^ 4 = 2 ^ 31 := rfl
              _ ≤ S.top * 2 ^ hi0bits S.top := hh_lo
              _ = S.top * 2 ^ (k % 32) * 2 ^ 4 := by rw [← hp4, Nat.mul_assoc]
          · decide
        have hmul_hi : S.top * 2 ^ (k % 32) < 2 ^ 28 := by
          apply Nat.lt_of_mul_lt_mul_right (a := 2 ^ 4)
          calc S.top * 2 ^ (k % 32) * 2 ^ 4 = S.top * 2 ^ hi0bits S.top := by rw [← hp4, Nat.mul_assoc]
            _ < 2 ^ 32 := hh_hi
            _ = 2 ^ 28 * 2 ^ 4 := rfl
        have hq0 : S.top / 2 ^ (32 - k % 32) = 0 := by
          apply Nat.div_eq_of_lt
          apply Nat.lt_of_mul_lt_mul_right (a := 2 ^ (k % 32))
          have hp32 : 2 ^ (32 - k % 32) * 2 ^ (k % 32) = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
          rw [hp32]; omega
        have hsh_eq : shl32 S.top (k % 32) = S.top * 2 ^ (k % 32) := by
          unfold shl32; exact Nat.mod_eq_of_lt (by omega)
        have hadd_lt : (if S.x.length = 1 then 0 else S.x.getD (S.x.length - 2) 0 / 2 ^ (32 - k % 32)) < 2 ^ (k % 32) := by
          split
          · exact Nat.two_pow_pos _
          · rename_i hne1
            have hidx : S.x.length - 2 < S.x.length := by
              have : 0 < S.x.length := List.length_pos_iff.2 hS.ne; omega
            have hmem : S.x.getD (S.x.length - 2) 0 ∈ S.x := by
              rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hidx]; exact List.getElem_mem _
            have hlt32 := hS.limbs _ hmem
            apply Nat.div_lt_of_lt_mul
            have hp32 : 2 ^ (32 - k % 32) * 2 ^ (k % 32) = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
            rw [hp32]; exact hlt32
        have htop_eq : S.x.getLastD 0 = S.top := rfl
        simp only [htop_eq, hq0, ne_eq, not_true_eq_false, ↓reduceIte, hsh_eq]
        have h28_split : 2 ^ 28 = (2 ^ (28 - k % 32)) * 2 ^ (k % 32) := by
          rw [← Nat.pow_add]; congr 1; omega
        have hS_lt_q : S.top + 1 ≤ 2 ^ (28 - k % 32) := by
          have : S.top < 2 ^ (28 - k % 32) :=
            Nat.lt_of_mul_lt_mul_right (a := 2 ^ (k % 32)) (by rw [← h28_split]; exact hmul_hi)
          omega
        constructor
        · omega
        · calc S.top * 2 ^ (k % 32) +
                (if S.x.length = 1 then 0 else S.x.getD (S.x.length - 2) 0 / 2 ^ (32 - k % 32))
              < S.top * 2 ^ (k % 32) + 2 ^ (k % 32) := by omega
            _ = (S.top + 1) * 2 ^ (k % 32) := by rw [Nat.add_mul, Nat.one_mul]
            _ ≤ 2 ^ (28 - k % 32) * 2 ^ (k % 32) := Nat.mul_le_mul_right _ hS_lt_q
            _ = 2 ^ 28 := h28_split.symm
    · have hr_pos : 0 < k % 32 := by omega
      have hr_lt : k % 32 < 32 := by omega
      obtain ⟨_, hne', htop'⟩ := lshiftLoop_spec hr_pos hr_lt S.x 0 hS.limbs hS.ne (Nat.two_pow_pos _)
      simp only [show (k % 32 != 0) = true by simp; omega, ↓reduceIte]
      unfold Bigint.top
      rw [getLastD_append_ne hne', htop' (Nat.ne_of_gt htop_pos)]
      have hq_lo : 2 ^ 27 ≤ S.top / 2 ^ (32 - k % 32) := by
        rw [Nat.le_div_iff_mul_le (Nat.two_pow_pos _)]
        apply Nat.le_of_mul_le_mul_right (c := 2 ^ hi0bits S.top)
        · have hp : 2 ^ (32 - k % 32) * 2 ^ hi0bits S.top = 2 ^ 4 := by
            rw [← Nat.pow_add]; congr 1; omega
          calc 2 ^ 27 * 2 ^ (32 - k % 32) * 2 ^ hi0bits S.top
              = 2 ^ 27 * (2 ^ (32 - k % 32) * 2 ^ hi0bits S.top) := Nat.mul_assoc _ _ _
            _ = 2 ^ 27 * 2 ^ 4 := by rw [hp]
            _ = 2 ^ 31 := rfl
            _ ≤ S.top * 2 ^ hi0bits S.top := hh_lo
        · exact Nat.two_pow_pos _
      have hq_hi : S.top / 2 ^ (32 - k % 32) < 2 ^ 28 := by
        apply Nat.div_lt_of_lt_mul
        apply Nat.lt_of_mul_lt_mul_right (a := 2 ^ hi0bits S.top)
        have hp : 2 ^ (32 - k % 32) * 2 ^ hi0bits S.top = 2 ^ 4 := by
          rw [← Nat.pow_add]; congr 1; omega
        calc S.top * 2 ^ hi0bits S.top < 2 ^ 32 := hh_hi
          _ = 2 ^ 28 * 2 ^ 4 := rfl
          _ = 2 ^ 28 * (2 ^ (32 - k % 32) * 2 ^ hi0bits S.top) := by rw [hp]
          _ = 2 ^ (32 - k % 32) * 2 ^ 28 * 2 ^ hi0bits S.top := by
              rw [Nat.mul_left_comm, Nat.mul_assoc]
      have htop_eq : S.x.getLastD 0 = S.top := rfl
      rw [htop_eq]
      have hq_ne : S.top / 2 ^ (32 - k % 32) ≠ 0 := by omega
      simp only [hq_ne, ne_eq, not_false_eq_true, ↓reduceIte]
      exact ⟨hq_lo, hq_hi⟩

private theorem quoremSub_spec_eq {q : Nat} (hq : q < 2 ^ 32) :
    ∀ (ss bs : List Nat) (carry borrow : Nat),
      Limbs32 ss → Limbs32 bs → ss.length = bs.length →
      carry < 2 ^ 32 → borrow ≤ 1 →
      q * limbsVal ss + carry + borrow ≤ limbsVal bs →
      (quoremSub q ss bs carry borrow).length = bs.length ∧
      Limbs32 (quoremSub q ss bs carry borrow) ∧
      limbsVal (quoremSub q ss bs carry borrow) + q * limbsVal ss + carry + borrow = limbsVal bs := by
  intro ss
  induction ss with
  | nil =>
    intro bs carry borrow _ _ hlen _ _ hle
    have : bs = [] := List.length_eq_zero_iff.1 (by simpa using hlen.symm)
    subst this
    simp only [limbsVal_nil, Nat.mul_zero, Nat.zero_add] at hle ⊢
    have : carry = 0 ∧ borrow = 0 := by omega
    simp [quoremSub, limbsVal, this, Limbs32]
  | cons s ss ih =>
    intro bs carry borrow hss hbs hlen hc hbr hle
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      have hs : s < 2 ^ 32 := hss s (by simp)
      have hb : b < 2 ^ 32 := hbs b (by simp)
      have hss' : Limbs32 ss := fun t ht => hss t (by simp [ht])
      have hbs' : Limbs32 bs := fun t ht => hbs t (by simp [ht])
      have hys_lt : s * q + carry < 2 ^ 64 := by
        have h1 : s * q ≤ (2 ^ 32 - 1) * (2 ^ 32 - 1) := Nat.mul_le_mul (by omega) (by omega)
        omega
      let ys := s * q + carry
      let carry' := ys / 2 ^ 32
      let y := (b + 2 ^ 64 - ys % 2 ^ 32 - borrow) % 2 ^ 64
      let borrow' := y / 2 ^ 32 % 2
      have hcarry'_lt : carry' < 2 ^ 32 := by omega
      have hborrow'_le : borrow' ≤ 1 := by omega
      have hstep_eq : y % 2 ^ 32 + ys % 2 ^ 32 + borrow = b + 2 ^ 32 * borrow' := by
        dsimp [y, borrow']; omega
      have hmul_id : q * (s + 2 ^ 32 * limbsVal ss) + carry + borrow =
          ys % 2 ^ 32 + borrow + 2 ^ 32 * (q * limbsVal ss + carry') := by
        have h1 : q * (s + 2 ^ 32 * limbsVal ss) = s * q + 2 ^ 32 * (q * limbsVal ss) := by
          rw [Nat.mul_add, Nat.mul_comm q s, Nat.mul_left_comm q (2 ^ 32)]
        have h2 : ys = ys % 2 ^ 32 + 2 ^ 32 * carry' := by
          have := Nat.div_add_mod ys (2 ^ 32); dsimp [carry']; omega
        rw [h1, Nat.mul_add]
        dsimp [ys] at h2 ⊢
        omega
      have hle' : q * limbsVal ss + carry' + borrow' ≤ limbsVal bs := by
        simp only [limbsVal_cons] at hle
        omega
      obtain ⟨r1, r2, r3⟩ := ih bs carry' borrow' hss' hbs' (by simp at hlen; omega)
        hcarry'_lt hborrow'_le hle'
      refine ⟨by change (quoremSub q ss bs carry' borrow').length + 1 = bs.length + 1; omega, ?_, ?_⟩
      · intro d hd
        simp only [quoremSub, List.mem_cons] at hd
        rcases hd with rfl | hd
        · exact Nat.mod_lt _ (by decide)
        · exact r2 d hd
      · change y % 2 ^ 32 + 2 ^ 32 * limbsVal (quoremSub q ss bs carry' borrow') +
            q * (s + 2 ^ 32 * limbsVal ss) + carry + borrow = b + 2 ^ 32 * limbsVal bs
        omega

private theorem trimKeep1_spec {x : List Nat} (hl : Limbs32 x) (hne : x ≠ []) :
    let res := if x.getLastD 0 == 0 then trimKeep1 x else x
    limbsVal res = limbsVal x ∧ Normal { x := res } := by
  by_cases ht : x.getLastD 0 = 0
  · simp only [ht, beq_self_eq_true, ↓reduceIte, trimKeep1]
    cases hth : trimHigh x with
    | nil =>
      have hv0 : limbsVal x = 0 := by
        have := trimHigh_val x; rw [hth] at this; simpa [limbsVal] using this.symm
      cases x with
      | nil => exact absurd rfl hne
      | cons d ds =>
        have hd0 : d = 0 := by simp [limbsVal] at hv0; omega
        have htail : limbsVal ds = 0 := by simp [limbsVal] at hv0; omega
        refine ⟨by simp [hd0, htail, limbsVal], ?_⟩
        exact ⟨fun a ha => by simp at ha; rw [ha, hd0]; decide, by simp, Or.inl rfl⟩
    | cons t ts =>
      have hne' : trimHigh x ≠ [] := by simp [hth]
      have hv : limbsVal (t :: ts) = limbsVal x := by rw [← hth]; exact trimHigh_val x
      have htop : (t :: ts).getLastD 0 ≠ 0 := by rw [← hth]; exact trimHigh_top_ne hne'
      have hlim : Limbs32 (t :: ts) := by rw [← hth]; exact limbs32_trimHigh hl
      exact ⟨hv, ⟨hlim, by simp, Or.inr htop⟩⟩
  · have hf : ¬(x.getLastD 0 == 0) = true := by simp [List.getLastD_eq_getLast?] at ht ⊢; exact ht
    rw [ite_eq_right hf]
    exact ⟨rfl, ⟨hl, hne, Or.inr ht⟩⟩

private theorem quorem_normal {b S : Bigint} (hb : Normal b) (hS : Normal S)
    (hlt : b.val < 10 * S.val) (hlo : 2 ^ 27 ≤ S.top) (hhi : S.top < 2 ^ 28) :
    let r := quorem b S
    b.val = r.1 * S.val + r.2.val ∧ r.2.val < S.val ∧ r.1 < 10 ∧ Normal r.2 := by
  have hS_pos : 0 < S.val := by
    have hge := (limbsVal_lt_top_succ S.x hS.limbs hS.ne).2
    have hmul : 0 < S.top * 2 ^ (32 * (S.x.length - 1)) := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
    change S.top * 2 ^ (32 * (S.x.length - 1)) ≤ S.val at hge
    omega
  unfold quorem
  by_cases hw_lt : b.wds < S.wds
  · simp only [hw_lt, ↓reduceIte]
    have hblt : b.val < S.val := (cmpSpec_proven b S hb hS).1.1 (by unfold cmp; simp; omega)
    exact ⟨by simp, hblt, by decide, hb⟩
  · simp only [hw_lt, ↓reduceIte]
    obtain ⟨hS_lt, hS_ge⟩ := limbsVal_lt_top_succ S.x hS.limbs hS.ne
    have hw_eq : b.wds = S.wds := by
      apply Classical.byContradiction; intro hne
      have hgt : S.wds < b.wds := by omega
      have hb_ge := top_lower hb (by have : 0 < S.wds := List.length_pos_iff.2 hS.ne; omega)
      have hpow_le : 2 ^ (32 * S.wds) ≤ 2 ^ (32 * (b.wds - 1)) :=
        Nat.pow_le_pow_right (by omega) (Nat.mul_le_mul_left _ (by omega))
      have hpow_eq : 2 ^ (32 * S.wds) = 2 ^ 32 * 2 ^ (32 * (S.wds - 1)) := by
        have : 32 * S.wds = 32 + 32 * (S.wds - 1) := by
          have : 0 < S.wds := List.length_pos_iff.2 hS.ne; omega
        rw [this, Nat.pow_add]
      have hS_bd : 10 * S.val < 2 ^ (32 * S.wds) := by
        rw [hpow_eq]
        have h1 : 10 * S.val < 10 * ((S.top + 1) * 2 ^ (32 * (S.x.length - 1))) :=
          Nat.mul_lt_mul_of_pos_left hS_lt (by omega)
        have h2 : 10 * (S.top + 1) ≤ 2 ^ 32 := by omega
        calc 10 * S.val < (10 * (S.top + 1)) * 2 ^ (32 * (S.wds - 1)) := by
              rw [Nat.mul_assoc]; exact h1
          _ ≤ 2 ^ 32 * 2 ^ (32 * (S.wds - 1)) := Nat.mul_le_mul_right _ h2
      omega
    obtain ⟨hb_lt, hb_ge⟩ := limbsVal_lt_top_succ b.x hb.limbs hb.ne
    have hlen_eq : S.x.length = b.x.length := hw_eq.symm
    let P := 2 ^ (32 * (b.x.length - 1))
    have hP_pos : 0 < P := Nat.two_pow_pos _
    rw [hlen_eq] at hS_lt hS_ge
    change S.val < (S.top + 1) * P at hS_lt
    change S.top * P ≤ S.val at hS_ge
    change b.val < (b.top + 1) * P at hb_lt
    change b.top * P ≤ b.val at hb_ge
    let q0 := b.top / (S.top + 1)
    have hq0_mul : q0 * (S.top + 1) ≤ b.top := by
      have := Nat.div_mul_le_self b.top (S.top + 1); exact this
    have hq0_le : q0 * S.val ≤ b.val := by
      calc q0 * S.val ≤ q0 * ((S.top + 1) * P) := Nat.mul_le_mul_left _ (Nat.le_of_lt hS_lt)
        _ = (q0 * (S.top + 1)) * P := (Nat.mul_assoc _ _ _).symm
        _ ≤ b.top * P := Nat.mul_le_mul_right _ hq0_mul
        _ ≤ b.val := hb_ge
    have hq0_lt10 : q0 ≤ 9 := by
      apply Classical.byContradiction; intro hc
      have h10 : 10 * S.val ≤ q0 * S.val := Nat.mul_le_mul_right _ (by omega)
      omega
    have hb1_spec :
        let b1 : Bigint :=
          if q0 != 0 then
            let x := quoremSub q0 S.x b.x 0 0
            { b with x := if x.getLastD 0 == 0 then trimKeep1 x else x }
          else b
        b1.val + q0 * S.val = b.val ∧ b1.val < 2 * S.val ∧ Normal b1 := by
      have hrem_lt : b.val - q0 * S.val < 2 * S.val := by
        have hdm : b.top < (q0 + 1) * (S.top + 1) := by
          have h1 := Nat.div_add_mod b.top (S.top + 1)
          have h2 := Nat.mod_lt b.top (by omega : 0 < S.top + 1)
          have h3 : (q0 + 1) * (S.top + 1) = (S.top + 1) * q0 + (S.top + 1) := by
            rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm q0]
          dsimp [q0] at h3 ⊢; omega
        have hb_hi : b.val < (q0 * S.top + S.top + q0 + 1) * P := by
          have : b.top + 1 ≤ q0 * S.top + S.top + q0 + 1 := by
            have : (q0 + 1) * (S.top + 1) = q0 * S.top + S.top + q0 + 1 := by
              rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one]; omega
            omega
          calc b.val < (b.top + 1) * P := hb_lt
            _ ≤ (q0 * S.top + S.top + q0 + 1) * P := Nat.mul_le_mul_right _ this
        have h2S : (S.top + q0 + 1) * P ≤ 2 * S.val := by
          calc (S.top + q0 + 1) * P ≤ (2 * S.top) * P := Nat.mul_le_mul_right _ (by omega)
            _ = 2 * (S.top * P) := Nat.mul_assoc _ _ _
            _ ≤ 2 * S.val := Nat.mul_le_mul_left _ hS_ge
        have hadd : (q0 * S.top + S.top + q0 + 1) * P = q0 * (S.top * P) + (S.top + q0 + 1) * P := by
          simp only [Nat.add_mul, Nat.mul_assoc]
          omega
        have hq0S : q0 * (S.top * P) ≤ q0 * S.val := Nat.mul_le_mul_left _ hS_ge
        omega
      by_cases hq0z : q0 = 0
      · simp only [show q0 = 0 from hq0z, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte,
          Nat.zero_mul, Nat.add_zero]
        exact ⟨trivial, by simpa [hq0z] using hrem_lt, hb⟩
      · have hne' : (q0 != 0) = true := by simp [hq0z]
        simp only [hne', ↓reduceIte]
        obtain ⟨hx_len, hx_lim, hx_val⟩ :=
          quoremSub_spec_eq (q := q0) (by omega) S.x b.x 0 0 hS.limbs hb.limbs hlen_eq
            (by decide) (by decide) (by unfold Bigint.val at hq0_le; omega)
        have hx_ne : quoremSub q0 S.x b.x 0 0 ≠ [] := by
          intro he; rw [he] at hx_len; exact hb.ne (List.length_eq_zero_iff.1 (by simpa using hx_len.symm))
        obtain ⟨ht_val, ht_norm⟩ := trimKeep1_spec hx_lim hx_ne
        refine ⟨?_, ?_, ⟨ht_norm.limbs, ht_norm.ne, ht_norm.top⟩⟩
        · change limbsVal _ + q0 * S.val = b.val
          rw [ht_val]; unfold Bigint.val; omega
        · change limbsVal _ < 2 * S.val
          rw [ht_val]
          change limbsVal (quoremSub q0 S.x b.x 0 0) + q0 * S.val + 0 + 0 = b.val at hx_val
          omega
    obtain ⟨hb1_add, hb1_lt2, hb1_norm⟩ := hb1_spec
    have hstep : ∀ (b1 : Bigint), b1.val + q0 * S.val = b.val → b1.val < 2 * S.val → Normal b1 →
        let r := if 0 ≤ cmp b1 S then
          let x := quoremSub 1 S.x b1.x 0 0
          (q0 + 1, { b1 with x := if x.getLastD 0 == 0 then trimKeep1 x else x })
        else (q0, b1)
        b.val = r.1 * S.val + r.2.val ∧ r.2.val < S.val ∧ r.1 < 10 ∧ Normal r.2 := by
      intro b1 hb1_add hb1_lt2 hb1_norm
      by_cases hcmp : 0 ≤ cmp b1 S
      · simp only [hcmp, ↓reduceIte]
        have hge : S.val ≤ b1.val := by
          by_cases heq : cmp b1 S = 0
          · have := (cmpSpec_proven b1 S hb1_norm hS).2.1.1 heq; omega
          · have := (cmpSpec_proven b1 S hb1_norm hS).2.2.1 (by omega); omega
        have hw1_eq : S.x.length = b1.x.length := by
          have h1 : b1.wds ≥ S.wds := by
            by_cases h : b1.wds < S.wds
            · exfalso
              have hlt' : b1.val < S.val :=
                (cmpSpec_proven b1 S hb1_norm hS).1.1 (by unfold cmp; simp; omega)
              omega
            · omega
          have h2 : b1.wds ≤ S.wds := by
            by_cases h : S.wds < b1.wds
            · exfalso
              have hb1_lo := top_lower hb1_norm (by have : 0 < S.wds := List.length_pos_iff.2 hS.ne; omega)
              have hpow_le : 2 ^ (32 * S.wds) ≤ 2 ^ (32 * (b1.wds - 1)) :=
                Nat.pow_le_pow_right (by omega) (Nat.mul_le_mul_left _ (by omega))
              have hpow_eq : 2 ^ (32 * S.wds) = 2 ^ 32 * 2 ^ (32 * (S.wds - 1)) := by
                have : 32 * S.wds = 32 + 32 * (S.wds - 1) := by
                  have : 0 < S.wds := List.length_pos_iff.2 hS.ne; omega
                rw [this, Nat.pow_add]
              have h2S_lt : 2 * S.val < 2 ^ (32 * S.wds) := by
                rw [hpow_eq]
                have h1 := Nat.mul_lt_mul_of_pos_left hS_lt (by omega : 0 < 2)
                have h2 : 2 * (S.top + 1) ≤ 2 ^ 32 := by omega
                have hP_eq : P = 2 ^ (32 * (S.wds - 1)) := by unfold P Bigint.wds; rw [hlen_eq]
                rw [← hP_eq]
                calc 2 * S.val < (2 * (S.top + 1)) * P := by rw [Nat.mul_assoc]; exact h1
                  _ ≤ 2 ^ 32 * P := Nat.mul_le_mul_right _ h2
              omega
            · omega
          exact Nat.le_antisymm h1 h2
        obtain ⟨hx_len, hx_lim, hx_val⟩ :=
          quoremSub_spec_eq (q := 1) (by decide) S.x b1.x 0 0 hS.limbs hb1_norm.limbs hw1_eq
            (by decide) (by decide) (by unfold Bigint.val at hge; omega)
        have hx_ne : quoremSub 1 S.x b1.x 0 0 ≠ [] := by
          intro he; rw [he] at hx_len; exact hb1_norm.ne (List.length_eq_zero_iff.1 (by simpa using hx_len.symm))
        obtain ⟨ht_val, ht_norm⟩ := trimKeep1_spec hx_lim hx_ne
        have hq1_lt : q0 + 1 < 10 := by
          apply Classical.byContradiction; intro hc
          have : 10 * S.val ≤ (q0 + 1) * S.val := Nat.mul_le_mul_right _ (by omega)
          rw [Nat.add_mul, Nat.one_mul] at this
          omega
        refine ⟨?_, ?_, hq1_lt, ⟨ht_norm.limbs, ht_norm.ne, ht_norm.top⟩⟩
        · change b.val = (q0 + 1) * S.val + limbsVal _
          rw [ht_val, Nat.add_mul, Nat.one_mul]; unfold Bigint.val at *; omega
        · change limbsVal _ < S.val
          rw [ht_val]; unfold Bigint.val at *; omega
      · simp only [hcmp, ↓reduceIte]
        have hlt_S : b1.val < S.val := (cmpSpec_proven b1 S hb1_norm hS).1.1 (by omega)
        exact ⟨by omega, hlt_S, by omega, hb1_norm⟩
    exact hstep _ hb1_add hb1_lt2 hb1_norm

end PyLean.Binary64
