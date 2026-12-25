import PyLean.Binary64.OpenProofs2
import PyLean.Binary64.Props4
import PyLean.Binary64.StrtodProps

/-!
Shared rational power-of-10 and `F64` rounding arithmetic for `Binary64`
decimal conversion proofs (`Dtoa` & `Strtod`).
-/

namespace PyLean.Binary64

open F64 Bigint

/-! ## 0. Tiny core helpers -/

theorem nat_pow_ne_zero {a : Nat} (ha : 0 < a) (n : Nat) : a ^ n ≠ 0 :=
  Nat.ne_of_gt (Nat.pow_pos ha)

theorem rat_lt_of_lt_of_le {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by
  grind

theorem rat_inv_pos {b : Rat} (hb : 0 < b) : 0 < b⁻¹ := by
  refine Classical.byContradiction fun h => ?_
  have hle : b⁻¹ ≤ 0 := Rat.not_lt.1 h
  have hmul : b * b⁻¹ ≤ b * 0 := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt hb)
  rw [Rat.mul_inv_cancel b (Rat.ne_of_gt hb), Rat.mul_zero] at hmul
  exact absurd hmul (by decide)

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (rat_inv_pos hb)

theorem abs_mul (u v : Rat) : Rat.abs (u * v) = Rat.abs u * Rat.abs v := by
  by_cases hu : u < 0 <;> by_cases hv : v < 0
  · have hpos : 0 ≤ u * v := by
      have := Rat.mul_nonneg (show 0 ≤ -u by grind) (show 0 ≤ -v by grind)
      have heq : (-u) * (-v) = u * v := by grind
      rwa [heq] at this
    rw [abs_of_nonneg hpos, abs_of_nonpos (Rat.le_of_lt hu), abs_of_nonpos (Rat.le_of_lt hv)]
    grind
  · have hnp : u * v ≤ 0 := by
      have := Rat.mul_nonneg (show 0 ≤ -u by grind) (Rat.not_lt.1 hv)
      have heq : (-u) * v = -(u * v) := by grind
      grind
    rw [abs_of_nonpos hnp, abs_of_nonpos (Rat.le_of_lt hu), abs_of_nonneg (Rat.not_lt.1 hv)]
    grind
  · have hnp : u * v ≤ 0 := by
      have := Rat.mul_nonneg (Rat.not_lt.1 hu) (show 0 ≤ -v by grind)
      have heq : u * (-v) = -(u * v) := by grind
      grind
    rw [abs_of_nonpos hnp, abs_of_nonneg (Rat.not_lt.1 hu), abs_of_nonpos (Rat.le_of_lt hv)]
    grind
  · have hnn : 0 ≤ u * v := Rat.mul_nonneg (Rat.not_lt.1 hu) (Rat.not_lt.1 hv)
    rw [abs_of_nonneg hnn, abs_of_nonneg (Rat.not_lt.1 hu), abs_of_nonneg (Rat.not_lt.1 hv)]

theorem rat_inv_le_of_le {a b : Rat} (ha : 0 < a) (h : a ≤ b) : b⁻¹ ≤ a⁻¹ := by
  have hb : 0 < b := rat_lt_of_lt_of_le ha h
  have h1 : a⁻¹ * a ≤ a⁻¹ * b := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt (rat_inv_pos ha))
  rw [Rat.inv_mul_cancel a (Rat.ne_of_gt ha)] at h1
  have h2 : (1 : Rat) * b⁻¹ ≤ (a⁻¹ * b) * b⁻¹ :=
    Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_inv_pos hb))
  rw [Rat.one_mul, Rat.mul_assoc, Rat.mul_inv_cancel b (Rat.ne_of_gt hb), Rat.mul_one] at h2
  exact h2

theorem rat_le_of_mul_le_mul_right' {a b c : Rat} (h : a * c ≤ b * c) (hc : 0 < c) : a ≤ b := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (rat_inv_pos hc))
  rw [Rat.mul_assoc, Rat.mul_assoc, Rat.mul_inv_cancel c (Rat.ne_of_gt hc), Rat.mul_one, Rat.mul_one] at h1
  exact h1

theorem rat_lt_of_mul_lt_mul_right' {a b c : Rat} (h : a * c < b * c) (hc : 0 < c) : a < b := by
  refine Classical.byContradiction fun hle => ?_
  have := Rat.mul_le_mul_of_nonneg_right (Rat.not_lt.1 hle) (Rat.le_of_lt hc)
  grind

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  rw [Rat.div_def]
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    rw [Rat.mul_assoc, Rat.inv_mul_cancel c (Rat.ne_of_gt hc), Rat.mul_one] at h1
    exact h1
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (rat_inv_pos hc))
    rw [Rat.mul_assoc, Rat.mul_inv_cancel c (Rat.ne_of_gt hc), Rat.mul_one] at h1
    exact h1

theorem rat_div_le_iff {a b c : Rat} (hc : 0 < c) : a / c ≤ b ↔ a ≤ b * c := by
  rw [Rat.div_def]
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    rw [Rat.mul_assoc, Rat.inv_mul_cancel c (Rat.ne_of_gt hc), Rat.mul_one] at h1
    exact h1
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (rat_inv_pos hc))
    rw [Rat.mul_assoc, Rat.mul_inv_cancel c (Rat.ne_of_gt hc), Rat.mul_one] at h1
    exact h1

theorem rat_div_eq_iff {a b c : Rat} (hc : c ≠ 0) : a / c = b ↔ a = b * c := by
  rw [Rat.div_def]
  constructor
  · intro h; rw [← h, Rat.mul_assoc, Rat.inv_mul_cancel c hc, Rat.mul_one]
  · intro h; rw [h, Rat.mul_assoc, Rat.mul_inv_cancel c hc, Rat.mul_one]

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a / b := by
  by_cases hz : b = 0
  · subst hz; simp [Rat.div_def]
  · rw [Rat.div_def]
    exact Rat.mul_nonneg ha (Rat.le_of_lt (rat_inv_pos (by grind)))

/-! ## 1. Rational powers of 10 -/

/-- `10 ^ k` as a rational, for any integer `k`. -/
def pow10Q (k : Int) : Rat :=
  if 0 ≤ k then ((10 ^ k.toNat : Nat) : Rat) else mkRat 1 (10 ^ (-k).toNat)

theorem pow10Q_natCast (n : Nat) : pow10Q (n : Int) = ((10 ^ n : Nat) : Rat) := by
  simp [pow10Q]

theorem pow10Q_zero : pow10Q 0 = 1 := by simp [pow10Q]

theorem pow10Q_one : pow10Q 1 = 10 := by simp [pow10Q]

theorem pow10Q_neg_natCast (n : Nat) : pow10Q (-(n : Int)) = (((10 ^ n : Nat) : Rat))⁻¹ := by
  by_cases hn : n = 0
  · subst hn; simp only [Int.natCast_zero, Int.neg_zero, pow10Q_zero, Nat.pow_zero]; rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.inv_eq_of_mul_eq_one (a := 1) (b := 1) (Rat.mul_one 1)]
  · have hlt : ¬ (0 : Int) ≤ -(n : Int) := by omega
    simp only [pow10Q, hlt, ↓reduceIte]
    have ht : (-(-(n : Int))).toNat = n := by omega
    rw [ht]
    have e := Rat.mkRat_eq_div (1 : Int) (10 ^ n)
    show mkRat 1 (10 ^ n) = _
    rw [e, Rat.div_def]
    simp

theorem pow10Q_pos (k : Int) : 0 < pow10Q k := by
  unfold pow10Q
  split
  · exact natCast_pos' (Nat.pow_pos (by decide))
  · have e := Rat.mkRat_eq_div (1 : Int) (10 ^ (-k).toNat)
    show 0 < mkRat 1 (10 ^ (-k).toNat)
    rw [e, Rat.div_def]
    exact Rat.mul_pos (by decide) (rat_inv_pos (natCast_pos' (Nat.pow_pos (by decide))))

theorem pow10Q_ne (k : Int) : pow10Q k ≠ 0 := Rat.ne_of_gt (pow10Q_pos k)

theorem pow10Q_neg (k : Int) : pow10Q (-k) = (pow10Q k)⁻¹ := by
  rcases Int.le_total 0 k with h | h
  · obtain ⟨n, rfl⟩ : ∃ n : Nat, k = n := ⟨k.toNat, by omega⟩
    rw [pow10Q_neg_natCast, pow10Q_natCast]
  · obtain ⟨n, rfl⟩ : ∃ n : Nat, k = -(n : Int) := ⟨(-k).toNat, by omega⟩
    rw [Int.neg_neg, pow10Q_natCast, pow10Q_neg_natCast, Rat.inv_inv]

theorem pow10Q_add (a b : Int) : pow10Q (a + b) = pow10Q a * pow10Q b := by
  have hnat : ∀ m n : Nat,
      ((10 ^ (m + n) : Nat) : Rat) = ((10 ^ m : Nat) : Rat) * ((10 ^ n : Nat) : Rat) := by
    intro m n; rw [Nat.pow_add, Rat.natCast_mul]
  have hpos_ne : ∀ m : Nat, ((10 ^ m : Nat) : Rat) ≠ 0 :=
    fun m => Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
  rcases Int.le_total 0 a with ha | ha <;> rcases Int.le_total 0 b with hb | hb
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, a = m := ⟨a.toNat, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ n : Nat, b = n := ⟨b.toNat, by omega⟩
    rw [show (m : Int) + (n : Int) = ((m + n : Nat) : Int) by omega,
      pow10Q_natCast, pow10Q_natCast, pow10Q_natCast, hnat]
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, a = m := ⟨a.toNat, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ n : Nat, b = -(n : Int) := ⟨(-b).toNat, by omega⟩
    by_cases hle : n ≤ m
    · rw [show (m : Int) + -(n : Int) = ((m - n : Nat) : Int) by omega,
        pow10Q_natCast, pow10Q_natCast, pow10Q_neg_natCast]
      have hm : ((10 ^ m : Nat) : Rat) = ((10 ^ (m - n) : Nat) : Rat) * ((10 ^ n : Nat) : Rat) := by
        rw [← hnat, show m - n + n = m by omega]
      rw [hm, Rat.mul_assoc, Rat.mul_inv_cancel _ (hpos_ne n), Rat.mul_one]
    · rw [show (m : Int) + -(n : Int) = -((n - m : Nat) : Int) by omega,
        pow10Q_neg_natCast, pow10Q_natCast, pow10Q_neg_natCast]
      have hn : ((10 ^ n : Nat) : Rat) = ((10 ^ m : Nat) : Rat) * ((10 ^ (n - m) : Nat) : Rat) := by
        rw [← hnat, show m + (n - m) = n by omega]
      rw [hn]
      have h1 := hpos_ne m
      have h2 := hpos_ne (n - m)
      have hinv : (((10 ^ m : Nat) : Rat) * ((10 ^ (n - m) : Nat) : Rat))⁻¹ =
          ((10 ^ m : Nat) : Rat)⁻¹ * ((10 ^ (n - m) : Nat) : Rat)⁻¹ :=
        Rat.inv_eq_of_mul_eq_one (by grind)
      rw [hinv]; grind
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, a = -(m : Int) := ⟨(-a).toNat, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ n : Nat, b = n := ⟨b.toNat, by omega⟩
    by_cases hle : m ≤ n
    · rw [show -(m : Int) + (n : Int) = ((n - m : Nat) : Int) by omega,
        pow10Q_natCast, pow10Q_neg_natCast, pow10Q_natCast]
      have hn : ((10 ^ n : Nat) : Rat) = ((10 ^ m : Nat) : Rat) * ((10 ^ (n - m) : Nat) : Rat) := by
        rw [← hnat, show m + (n - m) = n by omega]
      rw [hn]; have := hpos_ne m; grind
    · rw [show -(m : Int) + (n : Int) = -((m - n : Nat) : Int) by omega,
        pow10Q_neg_natCast, pow10Q_neg_natCast, pow10Q_natCast]
      have hm : ((10 ^ m : Nat) : Rat) = ((10 ^ (m - n) : Nat) : Rat) * ((10 ^ n : Nat) : Rat) := by
        rw [← hnat, show m - n + n = m by omega]
      rw [hm]
      have h1 := hpos_ne (m - n)
      have h2 := hpos_ne n
      have hinv : (((10 ^ (m - n) : Nat) : Rat) * ((10 ^ n : Nat) : Rat))⁻¹ =
          ((10 ^ (m - n) : Nat) : Rat)⁻¹ * ((10 ^ n : Nat) : Rat)⁻¹ :=
        Rat.inv_eq_of_mul_eq_one (by grind)
      rw [hinv]; grind
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, a = -(m : Int) := ⟨(-a).toNat, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ n : Nat, b = -(n : Int) := ⟨(-b).toNat, by omega⟩
    rw [show -(m : Int) + -(n : Int) = -((m + n : Nat) : Int) by omega,
      pow10Q_neg_natCast, pow10Q_neg_natCast, pow10Q_neg_natCast, hnat]
    have h1 := hpos_ne m
    have h2 := hpos_ne n
    apply Rat.inv_eq_of_mul_eq_one; grind

theorem pow10Q_sub (a b : Int) : pow10Q (a - b) = pow10Q a / pow10Q b := by
  rw [Int.sub_eq_add_neg, pow10Q_add, pow10Q_neg, Rat.div_def]

theorem pow10Q_succ (k : Int) : pow10Q (k + 1) = 10 * pow10Q k := by
  rw [pow10Q_add, pow10Q_one, Rat.mul_comm]

theorem pow10Q_le {a b : Int} (h : a ≤ b) : pow10Q a ≤ pow10Q b := by
  obtain ⟨k, hk⟩ := Int.le.dest h
  rw [← hk, pow10Q_add, pow10Q_natCast]
  have h1 : (1 : Rat) ≤ ((10 ^ k : Nat) : Rat) := by
    exact_mod_cast Nat.one_le_pow k 10 (by decide)
  have := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt (pow10Q_pos a))
  simpa using this

theorem pow10Q_lt {a b : Int} (h : a < b) : pow10Q a < pow10Q b := by
  have h1 : pow10Q (a + 1) ≤ pow10Q b := pow10Q_le (by omega)
  rw [pow10Q_succ] at h1
  have := pow10Q_pos a
  grind

theorem pow10Q_eq_div (k : Int) :
    pow10Q k = ((10 ^ k.toNat : Nat) : Rat) / ((10 ^ (-k).toNat : Nat) : Rat) := by
  rcases Int.le_total 0 k with h | h
  · obtain ⟨n, rfl⟩ : ∃ n : Nat, k = n := ⟨k.toNat, by omega⟩
    have h1 : (n : Int).toNat = n := by omega
    have h2 : (-(n : Int)).toNat = 0 := by omega
    rw [pow10Q_natCast, h1, h2, Nat.pow_zero, show ((1 : Nat) : Rat) = 1 from rfl,
      Rat.div_def, Rat.inv_eq_of_mul_eq_one (a := 1) (b := 1) (Rat.mul_one 1), Rat.mul_one]
  · obtain ⟨n, rfl⟩ : ∃ n : Nat, k = -(n : Int) := ⟨(-k).toNat, by omega⟩
    rw [pow10Q_neg_natCast]
    have h1 : (-(n : Int)).toNat = 0 := by omega
    have h2 : (-(-(n : Int))).toNat = n := by omega
    rw [h1, h2]; simp [Rat.div_def]

theorem pow10Q_mul_pw (k : Int) : pow10Q k = (5 : Rat) ^ k * pw k := by
  have h5cast : ∀ n : Nat, (5 : Rat) ^ n = ((5 ^ n : Nat) : Rat) := by
    intro n
    induction n with
    | zero => simp
    | succ m ih =>
      rw [Nat.pow_succ, Rat.pow_succ, ih, Rat.natCast_mul]
      rfl
  have hnat : ∀ n : Nat, ((10 ^ n : Nat) : Rat) = (5 : Rat) ^ (n : Int) * pw (n : Int) := by
    intro n
    rw [Rat.zpow_natCast, pw_natCast, h5cast, ← Rat.natCast_mul]
    have heq : 10 ^ n = 5 ^ n * 2 ^ n := by rw [← Nat.mul_pow]
    rw [heq]
  rcases Int.le_total 0 k with h | h
  · obtain ⟨n, rfl⟩ : ∃ n : Nat, k = n := ⟨k.toNat, by omega⟩
    rw [pow10Q_natCast, hnat]
  · obtain ⟨n, rfl⟩ : ∃ n : Nat, k = -(n : Int) := ⟨(-k).toNat, by omega⟩
    rw [pow10Q_neg_natCast, Rat.zpow_neg, pw_neg, hnat]
    have h5ne : (5 : Rat) ^ (n : Int) ≠ 0 := by
      rw [Rat.zpow_natCast, h5cast]
      exact_mod_cast nat_pow_ne_zero (by decide : 0 < 5) n
    have h2ne : pw (n : Int) ≠ 0 := pw_ne _
    apply Rat.inv_eq_of_mul_eq_one; grind

theorem pow10Q_mul_eq_nat (n : Nat) : ((10 ^ n : Nat) : Rat) = ((5 ^ n * 2 ^ n : Nat) : Rat) := by
  have : 10 ^ n = 5 ^ n * 2 ^ n := by rw [← Nat.mul_pow]
  rw [this]

/-! ## 2. `F64` rounding error bounds and monotonicity -/

theorem abs_sub_comm (a b : Rat) : Rat.abs (a - b) = Rat.abs (b - a) := by
  rw [show a - b = -(b - a) by grind, abs_neg]

theorem abs_triangle (a b : Rat) : Rat.abs (a + b) ≤ Rat.abs a + Rat.abs b := by
  rw [abs_eq_ite, abs_eq_ite, abs_eq_ite]
  split <;> split <;> split <;> grind

theorem pw_le_overflowLimit {e : Int} (he : e ≤ 970) : pw e < overflowLimit := by
  have a : pw e ≤ pw 970 := pw_le he
  have b : pw 970 < overflowLimit := by
    unfold overflowLimit
    have h1 : (1 : Rat) < ((2 ^ 54 - 1 : Nat) : Rat) := by
      exact_mod_cast (by decide : 1 < 2 ^ 54 - 1)
    have := Rat.mul_lt_mul_of_pos_right h1 (pw_pos 970)
    rw [Rat.one_mul] at this; exact this
  grind

theorem ofRat_ge_of_rep' {q lo : Rat} (hrep : Rep binary64 lo)
    (h : lo ≤ q) (hq : (ofRat q).isFinite = true) :
    lo ≤ (ofRat q).toRat := by
  refine Classical.byContradiction fun hlt => ?_
  have h1 : (ofRat q).toRat < lo := by grind
  have hnear := ofRat_nearest_rep q hq hrep
  have ha1 : Rat.abs (q - lo) = q - lo := abs_of_nonneg (by grind)
  have ha2 : Rat.abs (q - (ofRat q).toRat) = q - (ofRat q).toRat := abs_of_nonneg (by grind)
  rw [ha1, ha2] at hnear; grind

theorem ofRat_le_of_rep' {q hi : Rat} (hrep : Rep binary64 hi)
    (h : q ≤ hi) (hq : (ofRat q).isFinite = true) :
    (ofRat q).toRat ≤ hi := by
  refine Classical.byContradiction fun hgt => ?_
  have h1 : hi < (ofRat q).toRat := by grind
  have hnear := ofRat_nearest_rep q hq hrep
  have ha1 : Rat.abs (q - hi) = hi - q := by rw [abs_of_nonpos (by grind)]; grind
  have ha2 : Rat.abs (q - (ofRat q).toRat) = (ofRat q).toRat - q := by
    rw [abs_of_nonpos (by grind)]; grind
  rw [ha1, ha2] at hnear; grind

theorem ofRat_lt_of_rep_gap {q hi : Rat} {gap : Rat}
    (h1 : q < hi - gap) (h2 : Rat.abs ((ofRat q).toRat - q) ≤ gap) :
    (ofRat q).toRat < hi := by
  have h := abs_eq_ite ((ofRat q).toRat - q)
  rw [h] at h2
  split at h2 <;> grind

theorem rounded_err_le_half {n d : Nat} (hd : 0 < d) (e : Int) :
    Rat.abs ((n : Rat) / d -
      ((roundInt (divPow2 n d e).1 (divPow2 n d e).2.1 (divPow2 n d e).2.2 : Nat) : Rat) * pw e)
      ≤ pw (e - 1) := by
  obtain ⟨hD, hr, hQ⟩ := divPow2_spec (n := n) hd e
  obtain ⟨_, _, h2, h3, h4⟩ := frac_facts hD hr
  let q := (divPow2 n d e).1
  let r := (divPow2 n d e).2.1
  let D := (divPow2 n d e).2.2
  have hnear : Rat.abs ((q : Rat) + (r : Rat) / D - (roundInt q r D : Nat)) ≤ 1 / 2 := by
    rcases roundInt_cases q r D with ⟨c1, he⟩ | ⟨c1, _, he⟩ | ⟨c1, _, he⟩ | ⟨c1, c2, he⟩ <;> rw [he]
    · have := h2 c1; rw [cast_succ]; unfold Rat.abs; split <;> grind
    · have := h3 c1; rw [cast_succ]; unfold Rat.abs; split <;> grind
    · have := h3 c1; unfold Rat.abs; split <;> grind
    · have := h4 c1 c2; unfold Rat.abs; split <;> grind
  have hp := pw_pos e
  have hv : (n : Rat) / d = ((q : Rat) + (r : Rat) / D) * pw e := by
    rw [hQ, Rat.div_mul_cancel (pw_ne e)]
  rw [hv]
  have e1 : ((q : Rat) + (r : Rat) / D) * pw e - (roundInt q r D : Nat) * pw e =
      ((q : Rat) + (r : Rat) / D - (roundInt q r D : Nat)) * pw e := by grind
  rw [e1, abs_mul_pos _ hp]
  calc Rat.abs ((q : Rat) + (r : Rat) / D - (roundInt q r D : Nat)) * pw e
      ≤ (1 / 2) * pw e := Rat.mul_le_mul_of_nonneg_right hnear (Rat.le_of_lt hp)
    _ = pw (-1) * pw e := by rw [pw_neg, pw_one, Rat.div_def, Rat.one_mul]
    _ = pw (e - 1) := by rw [← pw_add]; congr 1; omega

/-- Relative rounding error of `ofRat` in the normal range: `≤ 2^(-53) * |q|`. -/
theorem ofRat_err_rel {q : Rat} (hlo : pw (-1022) ≤ Rat.abs q) (hhi : Rat.abs q < overflowLimit) :
    (ofRat q).isFinite = true ∧ Rat.abs ((ofRat q).toRat - q) ≤ pw (-53) * Rat.abs q := by
  have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 hhi
  have hq0 : q ≠ 0 := by
    intro hz; subst hz
    have h0 : Rat.abs 0 = 0 := abs_of_nonneg (by decide)
    rw [h0] at hlo
    have := pw_pos (-1022); grind
  obtain ⟨hn, hd, hv⟩ := natAbs_div_den hq0
  have hre := roundExp_spec binary64 (by decide) hn hd
  let e := roundExp binary64 q.num.natAbs q.den
  have habs_eq : Rat.abs q = ((q.num.natAbs : Nat) : Rat) / q.den := by
    rw [abs_eq_ite, hv]
  have hgrid : pw e ≤ pw (-52) * Rat.abs q := by
    rcases hre.2.1 with ht | hg
    · change e = -1074 at ht
      rw [ht, show (-1074 : Int) = -52 + (-1022) by omega, pw_add]
      exact Rat.mul_le_mul_of_nonneg_left hlo (Rat.le_of_lt (pw_pos (-52)))
    · change pw (e + ((53 - 1 : Nat) : Int)) ≤ ((q.num.natAbs : Nat) : Rat) / q.den at hg
      rw [← habs_eq] at hg
      have he_eq : pw e = pw (-52) * pw (e + 52) := by rw [← pw_add]; congr 1; omega
      rw [he_eq]
      exact Rat.mul_le_mul_of_nonneg_left hg (Rat.le_of_lt (pw_pos (-52)))
  have herr_half : Rat.abs (((q.num.natAbs : Nat) : Rat) / q.den -
      (roundedInt binary64 q.num.natAbs q.den : Rat) * pw e) ≤ pw (e - 1) := by
    unfold roundedInt
    exact rounded_err_le_half hd e
  have herr_bound : pw (e - 1) ≤ pw (-53) * Rat.abs q := by
    rw [show e - 1 = -1 + e by omega, pw_add,
      show (-53 : Int) = -1 + (-52) by omega, pw_add, Rat.mul_assoc]
    exact Rat.mul_le_mul_of_nonneg_left hgrid (Rat.le_of_lt (pw_pos (-1)))
  refine ⟨hfin, ?_⟩
  rcases ofRat_cases hq0 with ⟨hge, _⟩ | ⟨m, em, hdec, hval, _⟩
  · rw [abs_eq_ite] at hhi; grind
  · rw [toRat_decoded hdec, hval]
    have hstep : Rat.abs ((roundedInt binary64 q.num.natAbs q.den : Rat) * pw e - Rat.abs q) ≤
        pw (-53) * Rat.abs q := by
      rw [habs_eq, abs_sub_comm]
      rw [habs_eq] at herr_bound
      exact Rat.le_trans herr_half herr_bound
    by_cases hneg : q < 0
    · simp only [hneg, decide_true, ↓reduceIte]
      have ha : Rat.abs q = -q := abs_of_nonpos (Rat.le_of_lt hneg)
      rw [ha] at hstep ⊢
      have e1 : -((roundedInt binary64 q.num.natAbs q.den : Rat) * pw e) - q =
          -((roundedInt binary64 q.num.natAbs q.den : Rat) * pw e - -q) := by grind
      rw [e1, abs_neg]; exact hstep
    · simp only [hneg, decide_false, Bool.false_eq_true, ↓reduceIte]
      have ha : Rat.abs q = q := abs_of_nonneg (Rat.not_lt.1 hneg)
      rw [ha] at hstep ⊢; exact hstep

/-- Multiplicative form of `ofRat_err_rel` for positive `q`. -/
theorem ofRat_rel_pos {q : Rat} (hlo : pw (-1022) ≤ q) (hhi : q < overflowLimit) :
    (ofRat q).isFinite = true ∧ (ofRat q).sign = false ∧
      (1 - pw (-53)) * q ≤ (ofRat q).toRat ∧ (ofRat q).toRat ≤ (1 + pw (-53)) * q := by
  have hqp : 0 < q := rat_lt_of_lt_of_le (pw_pos (-1022)) hlo
  have ha : Rat.abs q = q := abs_of_nonneg (Rat.le_of_lt hqp)
  obtain ⟨hf, herr⟩ := ofRat_err_rel (by rw [ha]; exact hlo) (by rw [ha]; exact hhi)
  rw [ha] at herr
  have hs : (ofRat q).sign = false := by
    rcases ofRat_cases (Rat.ne_of_gt hqp) with ⟨_, hinf⟩ | ⟨_, _, hdec, _, _⟩
    · rw [hinf, inf_isFinite] at hf; cases hf
    · rw [hdec.sign]; simp [show ¬ q < 0 by grind]
  rw [abs_eq_ite] at herr
  refine ⟨hf, hs, ?_, ?_⟩
  · split at herr <;> grind
  · split at herr <;> grind

/-- Absolute rounding error of `ofRat` in the subnormal range (any sign): `≤ 2^(-1075)`.
Keeps `e` abstract inside `rounded_err_le_half` to avoid evaluating `2 ^ 1074`. -/
theorem ofRat_err_subnormal_abs {q : Rat} (hhi : Rat.abs q < pw (-1022)) :
    (ofRat q).isFinite = true ∧ Rat.abs ((ofRat q).toRat - q) ≤ pw (-1075) := by
  by_cases hz : q = 0
  · subst hz
    rw [ofRat_zero, zero_toRat]
    simp only [Rat.sub_self, abs_of_nonneg (Rat.le_refl : (0 : Rat) ≤ 0)]
    exact ⟨zero_isFinite false, Rat.le_of_lt (pw_pos (-1075))⟩
  · have hqlim : Rat.abs q < overflowLimit :=
      rat_lt_of_lt_of_le hhi (Rat.le_of_lt (pw_le_overflowLimit (by decide)))
    have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 hqlim
    obtain ⟨hn, hd, hv⟩ := natAbs_div_den hz
    have hre := roundExp_spec binary64 (by decide) hn hd
    let e := roundExp binary64 q.num.natAbs q.den
    have habs_eq : Rat.abs q = ((q.num.natAbs : Nat) : Rat) / q.den := by
      rw [abs_eq_ite, hv]
    have he_eq : e = -1074 := by
      rcases hre.2.1 with ht | hg
      · exact ht
      · exfalso
        have hge : pw (-1022) ≤ pw (e + 52) :=
          pw_le (by have := hre.2.2; change -1074 ≤ e at this; omega)
        have hg' : pw (e + 52) ≤ Rat.abs q := by rw [habs_eq]; exact hg
        grind
    have herr_half : Rat.abs (((q.num.natAbs : Nat) : Rat) / q.den -
        (roundedInt binary64 q.num.natAbs q.den : Rat) * pw e) ≤ pw (e - 1) := by
      unfold roundedInt
      exact rounded_err_le_half hd e
    have hpw_eq : pw (e - 1) = pw (-1075) := by
      congr 1; omega
    have herr : Rat.abs ((roundedInt binary64 q.num.natAbs q.den : Rat) * pw e - Rat.abs q) ≤ pw (-1075) := by
      rw [habs_eq, abs_sub_comm]
      exact hpw_eq ▸ herr_half
    refine ⟨hfin, ?_⟩
    rcases ofRat_cases hz with ⟨hge, _⟩ | ⟨_, _, hdec, hval, _⟩
    · rw [abs_eq_ite] at hqlim; grind
    · rw [toRat_decoded hdec, hval]
      by_cases hneg : q < 0
      · simp only [hneg, decide_true, ↓reduceIte]
        have ha : Rat.abs q = -q := abs_of_nonpos (Rat.le_of_lt hneg)
        rw [ha] at herr
        have e1 : -((roundedInt binary64 q.num.natAbs q.den : Rat) * pw e) - q =
            -((roundedInt binary64 q.num.natAbs q.den : Rat) * pw e - -q) := by grind
        rw [e1, abs_neg]; exact herr
      · simp only [hneg, decide_false, Bool.false_eq_true, ↓reduceIte]
        have ha : Rat.abs q = q := abs_of_nonneg (Rat.not_lt.1 hneg)
        rw [ha] at herr; exact herr

/-- Absolute rounding error of `ofRat` in the nonnegative subnormal range. -/
theorem ofRat_err_subnormal {q : Rat} (hlo : 0 ≤ q) (hhi : q < pw (-1022)) :
    (ofRat q).isFinite = true ∧ Rat.abs ((ofRat q).toRat - q) ≤ pw (-1075) :=
  ofRat_err_subnormal_abs (by rwa [abs_of_nonneg hlo])

/-- Uniform error bound for any `q` with `|q| ≤ 512`. -/
theorem ofRat_err_le_512 {q : Rat} (h : Rat.abs q ≤ pw 9) :
    (ofRat q).isFinite = true ∧ Rat.abs ((ofRat q).toRat - q) ≤ pw (-44) := by
  by_cases hn : pw (-1022) ≤ Rat.abs q
  · have hlim : Rat.abs q < overflowLimit := by
      have hp9 := pw_le_overflowLimit (e := 9) (by decide)
      grind
    obtain ⟨hf, herr⟩ := ofRat_err_rel hn hlim
    refine ⟨hf, Rat.le_trans herr ?_⟩
    calc pw (-53) * Rat.abs q ≤ pw (-53) * pw 9 :=
          Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt (pw_pos (-53)))
      _ = pw (-44) := by rw [← pw_add]; congr 1
  · obtain ⟨hf, herr⟩ := ofRat_err_subnormal_abs (by grind : Rat.abs q < pw (-1022))
    exact ⟨hf, Rat.le_trans herr (pw_le (by decide))⟩

theorem ofRat_isFinite_le_512 {q : Rat} (h : Rat.abs q ≤ pw 9) : (ofRat q).isFinite = true :=
  (ofRat_isFinite q).2 (by have := pw_le_overflowLimit (e := 9) (by decide); grind)

/-- Multiplying a nonnegative finite float by `tens r` (`r ≤ 15`) is exact when the product
stays below `2^(-1022)`. -/
theorem mul_tens_exact_of_subnormal {u : F64} {r : Nat}
    (hf : u.isFinite = true) (hs : u.sign = false) (hr : r ≤ 15)
    (hprod : u.toRat * ((10 ^ r : Nat) : Rat) < pw (-1022)) :
    (F64.mul u (tens r)).isFinite = true ∧ (F64.mul u (tens r)).sign = false ∧
      (F64.mul u (tens r)).toRat = u.toRat * ((10 ^ r : Nat) : Rat) := by
  obtain ⟨htf, htr⟩ := tens_exact r (by omega)
  have hts : (tens r).sign = false := by
    cases hc : (tens r).sign
    · rfl
    · exfalso
      rw [toRat_of_finite htf, hc, ite_eq_left rfl] at htr
      have h0 : 0 ≤ ((tens r).mant : Rat) * pw (tens r).lsbExp :=
        Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
      have hp : 0 < ((10 ^ r : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
      grind
  rw [mul_of_finite hf htf, htr]
  by_cases hz : u.toRat = 0
  · rw [hz, Rat.zero_mul, ite_eq_left rfl, hs, hts]
    exact ⟨zero_isFinite false, zero_sign false, zero_toRat false⟩
  · have hpos : 0 < u.toRat := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at hz ⊢
      have := Rat.mul_nonneg (Rat.natCast_nonneg (a := u.mant)) (Rat.le_of_lt (pw_pos u.lsbExp))
      grind
    have htrp : 0 < ((10 ^ r : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
    have hpne : u.toRat * ((10 ^ r : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.mul_pos hpos htrp)
    rw [ite_eq_right hpne]
    have hbe0 : u.bexp = 0 := by
      refine Classical.byContradiction fun hne => ?_
      have h1 : pw (-1022) ≤ u.toRat := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
        have hm : pw ((52 : Nat) : Int) ≤ (u.mant : Rat) := by
          rw [pw_natCast 52]; unfold F64.mant; simp only [hne, ↓reduceIte]
          exact Rat.natCast_le_natCast.2 (Nat.le_add_right _ _)
        calc pw (-1022) = pw 52 * pw (-1074) := by rw [← pw_add]; congr 1
          _ ≤ (u.mant : Rat) * pw (-1074) := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt (pw_pos _))
          _ ≤ (u.mant : Rat) * pw u.lsbExp :=
              Rat.mul_le_mul_of_nonneg_left (pw_le (lsbExp_ge u)) Rat.natCast_nonneg
      have h10 : (1 : Rat) ≤ ((10 ^ r : Nat) : Rat) := by
        exact_mod_cast Nat.one_le_pow r 10 (by decide)
      have hmul : u.toRat * 1 ≤ u.toRat * ((10 ^ r : Nat) : Rat) :=
        Rat.mul_le_mul_of_nonneg_left h10 (Rat.le_of_lt hpos)
      rw [Rat.mul_one] at hmul; grind
    have hval_eq : u.toRat * ((10 ^ r : Nat) : Rat) = ((u.mant * 10 ^ r : Nat) : Rat) * pw (-1074) := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
      have hl : u.lsbExp = -1074 := by unfold F64.lsbExp; rw [hbe0]; rfl
      rw [hl, Rat.natCast_mul]; grind
    have hmlt : u.mant * 10 ^ r < 2 ^ 52 := by
      rw [hval_eq] at hprod
      have h1 : ((u.mant * 10 ^ r : Nat) : Rat) < ((2 ^ 52 : Nat) : Rat) := by
        rw [← pw_natCast 52]
        apply rat_lt_of_mul_lt_mul_right' _ (pw_pos (-1074))
        rw [← pw_add]; simpa using hprod
      exact Rat.natCast_lt_natCast.1 h1
    have hrep : Rep binary64 (u.toRat * ((10 ^ r : Nat) : Rat)) :=
      ⟨u.mant * 10 ^ r, -1074, Nat.lt_trans hmlt (by decide : 2 ^ 52 < 2 ^ 53),
        by decide, Or.inl hval_eq⟩
    have hlim : Rat.abs (u.toRat * ((10 ^ r : Nat) : Rat)) < overflowLimit := by
      rw [abs_of_nonneg (Rat.le_of_lt (Rat.mul_pos hpos htrp))]
      have := pw_le_overflowLimit (e := -1022) (by decide); grind
    have hfin := (ofRat_isFinite _).2 hlim
    have hsign : (ofRat (u.toRat * ((10 ^ r : Nat) : Rat))).sign = false := by
      rcases ofRat_cases hpne with ⟨_, hinf⟩ | ⟨_, _, hdec, _, _⟩
      · rw [hinf, inf_isFinite] at hfin; cases hfin
      · rw [hdec.sign]; simp only [decide_eq_false_iff_not]
        exact Rat.not_lt.2 (Rat.le_of_lt (Rat.mul_pos hpos htrp))
    exact ⟨hfin, hsign, ofRat_exact hrep hlim⟩

/-- Relative-error multiplication in `pw (-53)` units with `1/16` second-order slack. -/
theorem mul_rel_units {x y : F64} {X Y c d : Rat}
    (hxf : x.isFinite = true) (hxs : x.sign = false)
    (hyf : y.isFinite = true) (hys : y.sign = false)
    (hXp : 0 < X) (hYp : 0 < Y)
    (hc : 0 ≤ c) (hd : 0 ≤ d) (hcd : c + d ≤ 100)
    (hxl : (1 - c * pw (-53)) * X ≤ x.toRat) (hxh : x.toRat ≤ (1 + c * pw (-53)) * X)
    (hyl : (1 - d * pw (-53)) * Y ≤ y.toRat) (hyh : y.toRat ≤ (1 + d * pw (-53)) * Y)
    (hlo : pw (-1022) ≤ (1 - c * pw (-53)) * (1 - d * pw (-53)) * (X * Y))
    (hhi : (1 + c * pw (-53)) * (1 + d * pw (-53)) * (X * Y) < overflowLimit) :
    (F64.mul x y).isFinite = true ∧ (F64.mul x y).sign = false ∧
      (1 - (c + d + 17 / 16) * pw (-53)) * (X * Y) ≤ (F64.mul x y).toRat ∧
      (F64.mul x y).toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y) := by
  have hp53_pos : 0 < pw (-53) := pw_pos (-53)
  have hp53_le : pw (-53) ≤ mkRat 1 (10 ^ 15) := by decide +kernel
  have hp53_le1 : pw (-53) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
  let a := c * pw (-53)
  let b := d * pw (-53)
  have ha0 : 0 ≤ a := Rat.mul_nonneg hc (Rat.le_of_lt hp53_pos)
  have hb0 : 0 ≤ b := Rat.mul_nonneg hd (Rat.le_of_lt hp53_pos)
  have hab_sum : a + b ≤ 100 * pw (-53) := by dsimp [a, b]; grind
  have hXYp : 0 < X * Y := Rat.mul_pos hXp hYp
  have ha_lt1 : a ≤ 1 / 2 := by
    have : 100 * pw (-53) ≤ 100 * mkRat 1 (10 ^ 15) :=
      Rat.mul_le_mul_of_nonneg_left hp53_le (by decide)
    grind
  have hb_lt1 : b ≤ 1 / 2 := by
    have : 100 * pw (-53) ≤ 100 * mkRat 1 (10 ^ 15) :=
      Rat.mul_le_mul_of_nonneg_left hp53_le (by decide)
    grind
  have hprod_lo : (1 - a) * (1 - b) * (X * Y) ≤ x.toRat * y.toRat := by
    calc (1 - a) * (1 - b) * (X * Y) = ((1 - a) * X) * ((1 - b) * Y) := by grind
      _ ≤ x.toRat * ((1 - b) * Y) :=
          Rat.mul_le_mul_of_nonneg_right hxl (Rat.mul_nonneg (by grind) (Rat.le_of_lt hYp))
      _ ≤ x.toRat * y.toRat := Rat.mul_le_mul_of_nonneg_left hyl (by
          have := Rat.mul_nonneg (show 0 ≤ 1 - a by grind) (Rat.le_of_lt hXp); grind)
  have hprod_hi : x.toRat * y.toRat ≤ (1 + a) * (1 + b) * (X * Y) := by
    calc x.toRat * y.toRat ≤ x.toRat * ((1 + b) * Y) := Rat.mul_le_mul_of_nonneg_left hyh (by
            have := Rat.mul_nonneg (show 0 ≤ 1 - a by grind) (Rat.le_of_lt hXp); grind)
      _ ≤ ((1 + a) * X) * ((1 + b) * Y) :=
          Rat.mul_le_mul_of_nonneg_right hxh (Rat.mul_nonneg (by grind) (Rat.le_of_lt hYp))
      _ = (1 + a) * (1 + b) * (X * Y) := by grind
  obtain ⟨hf, hs, hrl, hrh⟩ := ofRat_rel_pos (q := x.toRat * y.toRat) (by grind) (by grind)
  have hpne : x.toRat * y.toRat ≠ 0 :=
    Rat.ne_of_gt (rat_lt_of_lt_of_le (pw_pos (-1022)) (by grind))
  rw [mul_of_finite hxf hyf, ite_eq_right hpne]
  have hab_slack : a * b + (a + b + a * b) * pw (-53) ≤ (1 / 16) * pw (-53) := by
    have hab1 : a * b ≤ (100 * pw (-53)) * (100 * pw (-53)) := by
      calc a * b ≤ (100 * pw (-53)) * b := Rat.mul_le_mul_of_nonneg_right (by grind) hb0
        _ ≤ (100 * pw (-53)) * (100 * pw (-53)) :=
            Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)
    have h2 : (100 * pw (-53)) * (100 * pw (-53)) ≤ (10000 * mkRat 1 (10 ^ 15)) * pw (-53) := by
      have : 10000 * pw (-53) ≤ 10000 * mkRat 1 (10 ^ 15) :=
        Rat.mul_le_mul_of_nonneg_left hp53_le (by decide)
      have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hp53_pos)
      grind
    have h3 : (a + b + a * b) * pw (-53) ≤ (101 * mkRat 1 (10 ^ 15)) * pw (-53) := by
      have hab_s : a * b ≤ pw (-53) := by
        have : (10000 * mkRat 1 (10 ^ 15) : Rat) ≤ 1 := by decide +kernel
        have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hp53_pos)
        grind
      have := Rat.mul_le_mul_of_nonneg_right (show a + b + a * b ≤ 101 * mkRat 1 (10 ^ 15) by
        have : 101 * pw (-53) ≤ 101 * mkRat 1 (10 ^ 15) :=
          Rat.mul_le_mul_of_nonneg_left hp53_le (by decide)
        grind) (Rat.le_of_lt hp53_pos)
      exact this
    have hcst : (10000 * mkRat 1 (10 ^ 15) + 101 * mkRat 1 (10 ^ 15) : Rat) ≤ 1 / 16 := by
      decide +kernel
    have := Rat.mul_le_mul_of_nonneg_right hcst (Rat.le_of_lt hp53_pos)
    grind
  refine ⟨hf, hs, ?_, ?_⟩
  · calc (1 - (c + d + 17 / 16) * pw (-53)) * (X * Y)
        ≤ (1 - pw (-53)) * ((1 - a) * (1 - b) * (X * Y)) := by
          have hcoef : 1 - (c + d + 17 / 16) * pw (-53) ≤ (1 - pw (-53)) * ((1 - a) * (1 - b)) := by
            have : (1 - pw (-53)) * ((1 - a) * (1 - b)) =
                1 - a - b - pw (-53) + a * b + (a + b) * pw (-53) - a * b * pw (-53) := by grind
            rw [this]
            have : a * b * pw (-53) ≤ a * b := by
              have := Rat.mul_le_mul_of_nonneg_left hp53_le1 (Rat.mul_nonneg ha0 hb0)
              simpa using this
            have : 0 ≤ (a + b) * pw (-53) := Rat.mul_nonneg (by grind) (Rat.le_of_lt hp53_pos)
            dsimp [a, b] at *; grind
          have := Rat.mul_le_mul_of_nonneg_right hcoef (Rat.le_of_lt hXYp); grind
      _ ≤ (1 - pw (-53)) * (x.toRat * y.toRat) :=
          Rat.mul_le_mul_of_nonneg_left hprod_lo (by grind)
      _ ≤ _ := hrl
  · calc _ ≤ (1 + pw (-53)) * (x.toRat * y.toRat) := hrh
      _ ≤ (1 + pw (-53)) * ((1 + a) * (1 + b) * (X * Y)) :=
          Rat.mul_le_mul_of_nonneg_left hprod_hi (by grind)
      _ ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y) := by
          have hcoef : (1 + pw (-53)) * ((1 + a) * (1 + b)) ≤ 1 + (c + d + 17 / 16) * pw (-53) := by
            have : (1 + pw (-53)) * ((1 + a) * (1 + b)) =
                1 + a + b + pw (-53) + a * b + (a + b + a * b) * pw (-53) := by grind
            rw [this]; dsimp [a, b] at *; grind
          have := Rat.mul_le_mul_of_nonneg_right hcoef (Rat.le_of_lt hXYp); grind

/-- Relative-error division in `pw (-53)` units with `1/16` second-order slack. -/
theorem div_rel_units {x y : F64} {X Y c d : Rat}
    (hxf : x.isFinite = true) (hxs : x.sign = false)
    (hyf : y.isFinite = true) (hys : y.sign = false)
    (hXp : 0 < X) (hYp : 0 < Y)
    (hc : 0 ≤ c) (hd : 0 ≤ d) (hcd : c + d ≤ 100)
    (hxl : (1 - c * pw (-53)) * X ≤ x.toRat) (hxh : x.toRat ≤ (1 + c * pw (-53)) * X)
    (hyl : (1 - d * pw (-53)) * Y ≤ y.toRat) (hyh : y.toRat ≤ (1 + d * pw (-53)) * Y)
    (hlo : pw (-1022) ≤ (1 - c * pw (-53)) / (1 + d * pw (-53)) * (X / Y))
    (hhi : (1 + c * pw (-53)) / (1 - d * pw (-53)) * (X / Y) < overflowLimit) :
    (F64.div x y).isFinite = true ∧ (F64.div x y).sign = false ∧
      (1 - (c + d + 17 / 16) * pw (-53)) * (X / Y) ≤ (F64.div x y).toRat ∧
      (F64.div x y).toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X / Y) := by
  have hp53_pos : 0 < pw (-53) := pw_pos (-53)
  have hp53_le : pw (-53) ≤ mkRat 1 (10 ^ 15) := by decide +kernel
  have hp53_le1 : pw (-53) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
  let a := c * pw (-53)
  let b := d * pw (-53)
  have ha0 : 0 ≤ a := Rat.mul_nonneg hc (Rat.le_of_lt hp53_pos)
  have hb0 : 0 ≤ b := Rat.mul_nonneg hd (Rat.le_of_lt hp53_pos)
  have ha_lt1 : a ≤ 1 / 2 := by
    have : 100 * pw (-53) ≤ 100 * mkRat 1 (10 ^ 15) :=
      Rat.mul_le_mul_of_nonneg_left hp53_le (by decide)
    grind
  have hb_lt1 : b ≤ 1 / 2 := by
    have : 100 * pw (-53) ≤ 100 * mkRat 1 (10 ^ 15) :=
      Rat.mul_le_mul_of_nonneg_left hp53_le (by decide)
    grind
  have hypos : 0 < y.toRat := by
    have := Rat.mul_pos (show 0 < 1 - b by grind) hYp; grind
  have hyz : y.isZero = false := by
    cases hc' : y.isZero
    · rfl
    · exfalso; rw [toRat_of_isZero hc'] at hypos; grind
  have hxnn : 0 ≤ x.toRat := by
    have := Rat.mul_nonneg (show 0 ≤ 1 - a by grind) (Rat.le_of_lt hXp); grind
  have hqlo : (1 - a) / (1 + b) * (X / Y) ≤ x.toRat / y.toRat := by
    have h1bp : 0 < 1 + b := by grind
    have h1 : (1 - a) / (1 + b) * (X / Y) = ((1 - a) * X) / ((1 + b) * Y) := by
      simp only [Rat.div_def]
      have : ((1 + b) * Y)⁻¹ = (1 + b)⁻¹ * Y⁻¹ := Rat.inv_eq_of_mul_eq_one (by grind)
      rw [this]; grind
    rw [h1]
    calc ((1 - a) * X) / ((1 + b) * Y)
        ≤ x.toRat / ((1 + b) * Y) := by
          simp only [Rat.div_def]
          exact Rat.mul_le_mul_of_nonneg_right hxl
            (Rat.le_of_lt (rat_inv_pos (Rat.mul_pos h1bp hYp)))
      _ ≤ x.toRat / y.toRat := by
          have hinv : ((1 + b) * Y)⁻¹ ≤ y.toRat⁻¹ := rat_inv_le_of_le hypos hyh
          simp only [Rat.div_def]
          exact Rat.mul_le_mul_of_nonneg_left hinv hxnn
  have hqhi : x.toRat / y.toRat ≤ (1 + a) / (1 - b) * (X / Y) := by
    have h1bp : 0 < 1 - b := by grind
    have h1 : (1 + a) / (1 - b) * (X / Y) = ((1 + a) * X) / ((1 - b) * Y) := by
      simp only [Rat.div_def]
      have : ((1 - b) * Y)⁻¹ = (1 - b)⁻¹ * Y⁻¹ := Rat.inv_eq_of_mul_eq_one (by grind)
      rw [this]; grind
    rw [h1]
    calc x.toRat / y.toRat
        ≤ x.toRat / ((1 - b) * Y) := by
          have hinv : y.toRat⁻¹ ≤ ((1 - b) * Y)⁻¹ := rat_inv_le_of_le (Rat.mul_pos h1bp hYp) hyl
          simp only [Rat.div_def]
          exact Rat.mul_le_mul_of_nonneg_left hinv hxnn
      _ ≤ ((1 + a) * X) / ((1 - b) * Y) := by
          simp only [Rat.div_def]
          exact Rat.mul_le_mul_of_nonneg_right hxh
            (Rat.le_of_lt (rat_inv_pos (Rat.mul_pos h1bp hYp)))
  obtain ⟨hf, hs, hrl, hrh⟩ := ofRat_rel_pos (q := x.toRat / y.toRat) (by grind) (by grind)
  have hqne : x.toRat / y.toRat ≠ 0 :=
    Rat.ne_of_gt (rat_lt_of_lt_of_le (pw_pos (-1022)) (by grind))
  rw [div_of_finite hxf hyf hyz, ite_eq_right hqne]
  have hXYp : 0 < X / Y := rat_div_pos hXp hYp
  have hinv_lo : 1 - b ≤ (1 + b)⁻¹ := by
    apply rat_le_of_mul_le_mul_right' _ (show 0 < 1 + b by grind)
    rw [Rat.inv_mul_cancel _ (by grind)]
    have : (1 - b) * (1 + b) = 1 - b * b := by grind
    rw [this]; have : 0 ≤ b * b := Rat.mul_nonneg hb0 hb0; grind
  have hinv_hi : (1 - b)⁻¹ ≤ 1 + b + 2 * b * b := by
    apply rat_le_of_mul_le_mul_right' _ (show 0 < 1 - b by grind)
    rw [Rat.inv_mul_cancel _ (by grind)]
    have : (1 + b + 2 * b * b) * (1 - b) = 1 + b * b * (1 - 2 * b) := by grind
    rw [this]
    have : 0 ≤ b * b * (1 - 2 * b) := Rat.mul_nonneg (Rat.mul_nonneg hb0 hb0) (by grind)
    grind
  have hab_slack : a * b + 2 * b * b + 2 * a * b * b +
      (a + b + a * b + 2 * b * b + 2 * a * b * b) * pw (-53) ≤ (1 / 16) * pw (-53) := by
    have ha_bd : a ≤ 100 * pw (-53) := by
      have := Rat.mul_le_mul_of_nonneg_right (show c ≤ 100 by grind) (Rat.le_of_lt hp53_pos); grind
    have hb_bd : b ≤ 100 * pw (-53) := by
      have := Rat.mul_le_mul_of_nonneg_right (show d ≤ 100 by grind) (Rat.le_of_lt hp53_pos); grind
    have hab1 : a * b ≤ 10000 * mkRat 1 (10 ^ 15) * pw (-53) := by
      have t1 : a * b ≤ (100 * pw (-53)) * (100 * pw (-53)) := by
        calc a * b ≤ (100 * pw (-53)) * b := Rat.mul_le_mul_of_nonneg_right ha_bd hb0
          _ ≤ (100 * pw (-53)) * (100 * pw (-53)) := Rat.mul_le_mul_of_nonneg_left hb_bd (by grind)
      have t2 := Rat.mul_le_mul_of_nonneg_right
        (Rat.mul_le_mul_of_nonneg_left hp53_le (show (0 : Rat) ≤ 10000 by decide))
        (Rat.le_of_lt hp53_pos)
      grind
    have hbb1 : b * b ≤ 10000 * mkRat 1 (10 ^ 15) * pw (-53) := by
      have t1 : b * b ≤ (100 * pw (-53)) * (100 * pw (-53)) := by
        calc b * b ≤ (100 * pw (-53)) * b := Rat.mul_le_mul_of_nonneg_right hb_bd hb0
          _ ≤ (100 * pw (-53)) * (100 * pw (-53)) := Rat.mul_le_mul_of_nonneg_left hb_bd (by grind)
      have t2 := Rat.mul_le_mul_of_nonneg_right
        (Rat.mul_le_mul_of_nonneg_left hp53_le (show (0 : Rat) ≤ 10000 by decide))
        (Rat.le_of_lt hp53_pos)
      grind
    have habb : a * b * b ≤ 10000 * mkRat 1 (10 ^ 15) * pw (-53) := by
      have : a * (b * b) ≤ 1 * (b * b) := Rat.mul_le_mul_of_nonneg_right (by grind) (Rat.mul_nonneg hb0 hb0)
      grind
    have hrest : a + b + a * b + 2 * b * b + 2 * a * b * b ≤ 105 * mkRat 1 (10 ^ 15) := by
      have h1 : 10000 * mkRat 1 (10 ^ 15) * pw (-53) ≤ pw (-53) := by
        have : (10000 * mkRat 1 (10 ^ 15) : Rat) ≤ 1 := by decide +kernel
        have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hp53_pos); grind
      have h2 : (a + b + a * b + 2 * b * b + 2 * a * b * b) ≤ 105 * pw (-53) := by
        have : a + b ≤ 100 * pw (-53) := by dsimp [a, b]; grind
        grind
      have h3 := Rat.mul_le_mul_of_nonneg_left hp53_le (show (0 : Rat) ≤ 105 by decide)
      grind
    have := Rat.mul_le_mul_of_nonneg_right hrest (Rat.le_of_lt hp53_pos)
    have hcst : (50000 * mkRat 1 (10 ^ 15) + 105 * mkRat 1 (10 ^ 15) : Rat) ≤ 1 / 16 := by
      decide +kernel
    have := Rat.mul_le_mul_of_nonneg_right hcst (Rat.le_of_lt hp53_pos)
    grind
  refine ⟨hf, hs, ?_, ?_⟩
  · calc (1 - (c + d + 17 / 16) * pw (-53)) * (X / Y)
        ≤ (1 - pw (-53)) * ((1 - a) / (1 + b) * (X / Y)) := by
          have h1 : 1 - (a + b) ≤ (1 - a) / (1 + b) := by
            rw [Rat.div_def]
            calc 1 - (a + b) ≤ (1 - a) * (1 - b) := by
                  have := Rat.mul_nonneg ha0 hb0; grind
              _ ≤ (1 - a) * (1 + b)⁻¹ := Rat.mul_le_mul_of_nonneg_left hinv_lo (by grind)
          have h2 : 1 - (a + b) - pw (-53) ≤ (1 - pw (-53)) * (1 - (a + b)) := by
            have := Rat.mul_nonneg (show 0 ≤ a + b by grind) (Rat.le_of_lt hp53_pos); grind
          have h3 : 0 ≤ 1 - pw (-53) := by grind
          have h4 : 1 - (c + d + 17 / 16) * pw (-53) ≤ (1 - pw (-53)) * ((1 - a) / (1 + b)) := by
            have := Rat.mul_le_mul_of_nonneg_left h1 h3
            dsimp [a, b] at *; grind
          have := Rat.mul_le_mul_of_nonneg_right h4 (Rat.le_of_lt hXYp); grind
      _ ≤ (1 - pw (-53)) * (x.toRat / y.toRat) :=
          Rat.mul_le_mul_of_nonneg_left hqlo (by grind)
      _ ≤ _ := hrl
  · calc _ ≤ (1 + pw (-53)) * (x.toRat / y.toRat) := hrh
      _ ≤ (1 + pw (-53)) * ((1 + a) / (1 - b) * (X / Y)) :=
          Rat.mul_le_mul_of_nonneg_left hqhi (by grind)
      _ ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X / Y) := by
          have h1 : (1 + a) / (1 - b) ≤ 1 + a + b + a * b + 2 * b * b + 2 * a * b * b := by
            rw [Rat.div_def]
            calc (1 + a) * (1 - b)⁻¹ ≤ (1 + a) * (1 + b + 2 * b * b) :=
                  Rat.mul_le_mul_of_nonneg_left hinv_hi (by grind)
              _ = 1 + a + b + a * b + 2 * b * b + 2 * a * b * b := by grind
          have h2 : (1 + pw (-53)) * ((1 + a) / (1 - b)) ≤ 1 + (c + d + 17 / 16) * pw (-53) := by
            have := Rat.mul_le_mul_of_nonneg_left h1 (show 0 ≤ 1 + pw (-53) by grind)
            dsimp [a, b] at *; grind
          have := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt hXYp); grind

end PyLean.Binary64
