import PyLean.MathInt.FltFsumArith

/-!
# Proof of `FsumCorrectlyRounded` (`math.fsum`)

Proves Shewchuk's non-overlapping expansion invariant (`Good`) for `fsumInner` and `fsumStep`,
and the half-ULP rounding step in `fsumTop` and `fsumEnd`, discharging `mathint-fsum-correctly-rounded`.
-/

namespace PyLean.MathInt

open PyLean PyLean.Binary64 PyLean.Binary64.F64

/-! ## Expansion invariant (`BelowHalf`, `Good`) -/

/-- `|a| < 2^(e - 1)` for some exponent `e` such that `b` is an integer multiple of `2^e`. -/
def BelowHalf (a b : F64) : Prop :=
  ∃ e : Int, IsMult b.toRat e ∧ Rat.abs a.toRat < pw (e - 1)

theorem belowHalf_two_mul_lt {a b : F64} (hbn : b.toRat ≠ 0) (h : BelowHalf a b) :
    2 * Rat.abs a.toRat < Rat.abs b.toRat := by
  obtain ⟨e, hm, hlt⟩ := h
  have h2 : pw e = 2 * pw (e - 1) := by
    have hs := pw_succ (e - 1); rwa [show e - 1 + 1 = e by omega] at hs
  have hge := isMult_abs_ge hm hbn
  grind

theorem belowHalf_of_abs_le {a a' b : F64} (hle : Rat.abs a'.toRat ≤ Rat.abs a.toRat)
    (h : BelowHalf a b) : BelowHalf a' b := by
  obtain ⟨e, hm, hlt⟩ := h
  exact ⟨e, hm, by grind⟩

theorem belowHalf_trans {a b c : F64} (hbn : b.toRat ≠ 0)
    (h1 : BelowHalf a b) (h2 : BelowHalf b c) : BelowHalf a c := by
  have hab : Rat.abs a.toRat < Rat.abs b.toRat := by
    have := belowHalf_two_mul_lt hbn h1; have := abs_nonneg a.toRat; grind
  obtain ⟨ec, hmc, hbc⟩ := h2
  exact ⟨ec, hmc, by grind⟩

theorem belowHalf_of_ofRat {hi lo : F64} (hhi : hi.isFinite = true) (hz : hi.isZero = false)
    (hlo : lo.toRat ≠ 0) (heq : hi = ofRat (hi.toRat + lo.toRat)) :
    BelowHalf lo hi := by
  have hb := ofRat_err_bound hhi hz hlo heq
  let sameSign := decide ((hi.toRat < 0) = (lo.toRat < 0))
  have hule := ulpDir_le_lsbExp hi sameSign
  by_cases hodd : hi.mant % 2 = 1
  · refine ⟨hi.lsbExp, isMult_toRat hhi, ?_⟩
    have hlt := hb.2.2 hodd
    have hpw : pw (ulpDir hi sameSign - 1) ≤ pw (hi.lsbExp - 1) := pw_le (by omega)
    grind
  · have hev : hi.mant % 2 = 0 := by omega
    refine ⟨hi.lsbExp + 1, isMult_even_toRat hhi hev, ?_⟩
    have hle := hb.1
    have hlt : pw (ulpDir hi sameSign - 1) < pw (hi.lsbExp + 1 - 1) := pw_lt (by omega)
    grind

theorem toRat_ne_zero {x : F64} (hx : x.isFinite = true) (hz : x.isZero = false) :
    x.toRat ≠ 0 := by
  intro h0
  rw [(isZero_iff_toRat hx).2 h0] at hz
  cases hz

/-- Shewchuk non-overlapping increasing sequence of finite nonzero floats. -/
def Good : List F64 → Prop
  | [] => True
  | [x] => x.isFinite = true ∧ x.isZero = false
  | x :: y :: rest => x.isFinite = true ∧ x.isZero = false ∧ BelowHalf x y ∧ Good (y :: rest)

theorem good_tail {x : F64} {xs : List F64} (h : Good (x :: xs)) : Good xs := by
  cases xs with
  | nil => trivial
  | cons y ys => exact h.2.2.2

theorem good_head {x : F64} {xs : List F64} (h : Good (x :: xs)) :
    x.isFinite = true ∧ x.isZero = false := by
  cases xs with
  | nil => exact h
  | cons _ _ => exact ⟨h.1, h.2.1⟩

theorem good_head_below {x y : F64} {xs : List F64} (h : Good (x :: y :: xs)) : BelowHalf x y :=
  h.2.2.1

theorem good_all_fin_nz {ps : List F64} (h : Good ps) :
    ∀ x ∈ ps, x.isFinite = true ∧ x.isZero = false := by
  induction ps with
  | nil => intro x hx; cases hx
  | cons a rest ih =>
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hm
    · exact good_head h
    · exact ih (good_tail h) x hm

theorem good_append_singleton {ps : List F64} {x : F64}
    (hp : Good ps) (hx : x.isFinite = true) (hnz : x.isZero = false)
    (hb : ∀ a, ps.getLast? = some a → BelowHalf a x) :
    Good (ps ++ [x]) := by
  induction ps with
  | nil => exact ⟨hx, hnz⟩
  | cons a rest ih =>
    cases rest with
    | nil =>
      exact ⟨hp.1, hp.2, hb a rfl, hx, hnz⟩
    | cons b bs =>
      refine ⟨hp.1, hp.2.1, hp.2.2.1, ih hp.2.2.2 ?_⟩
      intro c hc
      exact hb c (by simpa [List.getLast?_cons_cons] using hc)

theorem good_of_append_left {xs ys : List F64} (h : Good (xs ++ ys)) : Good xs := by
  induction xs with
  | nil => trivial
  | cons a rest ih =>
    cases rest with
    | nil => exact good_head h
    | cons b bs => exact ⟨h.1, h.2.1, h.2.2.1, ih h.2.2.2⟩

theorem good_of_append_right {xs ys : List F64} (h : Good (xs ++ ys)) : Good ys := by
  induction xs with
  | nil => exact h
  | cons _ _ ih => exact ih (good_tail h)

theorem good_split_last {xs : List F64} {t : F64} (h : Good (xs ++ [t])) :
    t.isFinite = true ∧ t.isZero = false ∧ (∀ a, xs.getLast? = some a → BelowHalf a t) := by
  induction xs with
  | nil => exact ⟨h.1, h.2, fun _ ha => nomatch ha⟩
  | cons a rest ih =>
    cases rest with
    | nil => exact ⟨h.2.2.2.1, h.2.2.2.2, fun c hc => by simp at hc; subst hc; exact h.2.2.1⟩
    | cons b bs =>
      obtain ⟨h1, h2, h3⟩ := ih h.2.2.2
      exact ⟨h1, h2, fun c hc => h3 c (by simpa [List.getLast?_cons_cons] using hc)⟩

private theorem sum_abs_nonneg (ps : List F64) :
    0 ≤ (ps.map (fun x => Rat.abs x.toRat)).sum := by
  induction ps with
  | nil => simp
  | cons a rest ih =>
    simp only [List.map_cons, List.sum_cons]
    have := abs_nonneg a.toRat; grind

private theorem abs_sum_le_sum_abs (ps : List F64) :
    Rat.abs (ps.map (·.toRat)).sum ≤ (ps.map (fun x => Rat.abs x.toRat)).sum := by
  induction ps with
  | nil => simp [abs_of_nonneg (a := (0 : Rat)) (by decide)]
  | cons a rest ih =>
    simp only [List.map_cons, List.sum_cons]
    have := abs_triangle a.toRat (rest.map (·.toRat)).sum; grind

private theorem list_rev_ind {α : Type} {motive : List α → Prop}
    (h_nil : motive []) (h_snoc : ∀ init t, motive init → motive (init ++ [t])) :
    ∀ xs : List α, motive xs := by
  intro xs
  have h : ∀ ys : List α, motive ys.reverse := by
    intro ys
    induction ys with
    | nil => exact h_nil
    | cons a rest ih => rw [List.reverse_cons]; exact h_snoc rest.reverse a ih
  have := h xs.reverse
  rwa [List.reverse_reverse] at this

theorem good_abs_sum_le' (ps : List F64) :
    Good ps → ∀ (k : Int), (∀ t, ps.getLast? = some t → Rat.abs t.toRat < pw k) →
    (ps.map (fun x => Rat.abs x.toRat)).sum ≤ if ps.isEmpty then 0 else pw k - pw (-1074) := by
  induction ps using list_rev_ind with
  | h_nil => intro _ _ _; simp
  | h_snoc init t ih =>
    intro hg k hlt
    have hne_app : (init ++ [t]).isEmpty = false := by cases init <;> rfl
    simp only [hne_app, Bool.false_eq_true, ite_false]
    obtain ⟨htf, htz, hlast⟩ := good_split_last hg
    have htk : Rat.abs t.toRat < pw k := hlt t (by simp)
    rw [List.map_append, List.sum_append, List.map_singleton, List.sum_singleton]
    cases hinit : init.reverse with
    | nil =>
      have hi : init = [] := List.reverse_eq_nil_iff.1 hinit
      subst hi
      simp only [List.map_nil, List.sum_nil, Rat.zero_add]
      exact isMult_abs_le_sub (isMult_toRat_tiny htf) (toRat_ne_zero htf htz) htk
    | cons a rrest =>
      have hi : init = rrest.reverse ++ [a] := by
        simpa using congrArg List.reverse hinit
      have hga : Good init := good_of_append_left hg
      have hba : BelowHalf a t := hlast a (by rw [hi]; simp)
      obtain ⟨e, hme, hlt_a⟩ := hba
      have hih := ih hga e (fun c hc => by
        rw [hi] at hc; simp at hc; subst hc; have := pw_lt (by omega : e - 1 < e); grind)
      have hne : init.isEmpty = false := by rw [hi]; simp
      simp only [hne, Bool.false_eq_true, ite_false] at hih
      have hte : Rat.abs t.toRat ≤ pw k - pw e :=
        isMult_abs_le_sub hme (toRat_ne_zero htf htz) htk
      have hpw_le : pw (e - 1) ≤ pw e := pw_le (by omega)
      -- Wait: hih has pw e - pw (-1074), while hlt_a is < pw (e - 1) ≤ pw e!
      have := pw_pos (e - 1)
      have := pw_pos (-1074)
      have hsum_e : (init.map (fun x => Rat.abs x.toRat)).sum ≤ pw e - pw (-1074) := hih
      grind

theorem good_abs_sum_lt {ps : List F64} (hg : Good ps) {k : Int}
    (h : ps = [] ∨ ∃ t, ps.getLast? = some t ∧ Rat.abs t.toRat < pw k) :
    Rat.abs (ps.map (·.toRat)).sum < pw k := by
  have h1 := abs_sum_le_sum_abs ps
  rcases h with rfl | ⟨t, ht, hlt⟩
  · simp [abs_of_nonneg (a := (0 : Rat)) (by decide)]; exact pw_pos k
  · have h2 := good_abs_sum_le' ps hg k (fun t' ht' => by rw [ht] at ht'; cases ht'; exact hlt)
    have hne : ps.isEmpty = false := by cases ps; cases ht; rfl
    simp only [hne, Bool.false_eq_true, ite_false] at h2
    have := pw_pos (-1074); grind

theorem good_sum_lt_overflowLimit {ps : List F64} (hg : Good ps) :
    Rat.abs (ps.map (·.toRat)).sum < overflowLimit := by
  induction ps using list_rev_ind with
  | h_nil => simp [abs_of_nonneg (a := (0 : Rat)) (by decide)]; exact overflowLimit_pos
  | h_snoc init t _ =>
    obtain ⟨htf, htz, hlast⟩ := good_split_last hg
    rw [List.map_append, List.sum_append, List.map_singleton, List.sum_singleton]
    cases hinit : init.reverse with
    | nil =>
      have hi : init = [] := List.reverse_eq_nil_iff.1 hinit
      subst hi; simpa [Rat.zero_add] using abs_toRat_lt htf
    | cons a rrest =>
      have hi : init = rrest.reverse ++ [a] := by simpa using congrArg List.reverse hinit
      have hba : BelowHalf a t := hlast a (by rw [hi]; simp)
      obtain ⟨e, hme, hlt_a⟩ := hba
      have hinit_lt : Rat.abs (init.map (·.toRat)).sum < pw (e - 1) :=
        good_abs_sum_lt (good_of_append_left hg) (Or.inr ⟨a, by rw [hi]; simp, hlt_a⟩)
      have htri := abs_triangle (init.map (·.toRat)).sum t.toRat
      have hlim_eq : overflowLimit = pw 1024 - pw 970 := by
        unfold overflowLimit
        have h1 : pw 1024 = ((2 ^ 54 : Nat) : Rat) * pw 970 := by rw [← pw_natCast, ← pw_add]; congr 1
        have h2 : ((2 ^ 54 - 1 : Nat) : Rat) + 1 = ((2 ^ 54 : Nat) : Rat) := by
          exact_mod_cast (by decide : (2 ^ 54 - 1 : Nat) + 1 = 2 ^ 54)
        grind
      by_cases he : e ≤ 971
      · have h1 := abs_toRat_lt htf
        have h2 : pw (e - 1) ≤ pw 970 := pw_le (by omega)
        have h3 : Rat.abs t.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
          rw [abs_toRat_eq htf]
          have hm : (t.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) :=
            Rat.natCast_le_natCast.2 (by have := mant_lt t; omega)
          have hle := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt (pw_pos t.lsbExp))
          have hle2 := Rat.mul_le_mul_of_nonneg_left (pw_le (lsbExp_le t htf)) (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
          grind
        have h4 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 + pw 970 = overflowLimit := by
          unfold overflowLimit
          rw [show pw 971 = 2 * pw 970 from pw_succ 970]
          have hc : ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 = ((2 ^ 54 - 1 : Nat) : Rat) := by
            exact_mod_cast (by decide : (2 ^ 53 - 1 : Nat) * 2 + 1 = 2 ^ 54 - 1)
          grind
        grind
      · have ht_lt1024 : Rat.abs t.toRat < pw 1024 := by
          have := abs_toRat_lt htf; have := overflowLimit_lt_pow1024; grind
        have ht_le : Rat.abs t.toRat ≤ pw 1024 - pw e :=
          isMult_abs_le_sub hme (toRat_ne_zero htf htz) ht_lt1024
        have h2pw : pw e = 2 * pw (e - 1) := by
          have hs := pw_succ (e - 1); rwa [show e - 1 + 1 = e by omega] at hs
        have hpw_ge : pw 970 ≤ pw (e - 1) := pw_le (by omega)
        grind

theorem good_sign_dom {init : List F64} {t : F64} (hg : Good (init ++ [t])) :
    ((init ++ [t]).map (·.toRat)).sum ≠ 0 ∧
    ((((init ++ [t]).map (·.toRat)).sum < 0) ↔ t.toRat < 0) := by
  obtain ⟨htf, htz, hlast⟩ := good_split_last hg
  have htne := toRat_ne_zero htf htz
  rw [List.map_append, List.sum_append, List.map_singleton, List.sum_singleton]
  cases hinit : init.reverse with
  | nil =>
    have hi : init = [] := List.reverse_eq_nil_iff.1 hinit
    subst hi; simp [Rat.zero_add, htne]
  | cons a rrest =>
    have hi : init = rrest.reverse ++ [a] := by simpa using congrArg List.reverse hinit
    obtain ⟨e, hme, hlt_a⟩ := hlast a (by rw [hi]; simp)
    have hs_lt : Rat.abs (init.map (·.toRat)).sum < pw (e - 1) :=
      good_abs_sum_lt (good_of_append_left hg) (Or.inr ⟨a, by rw [hi]; simp, hlt_a⟩)
    have hge := isMult_abs_ge hme htne
    have hpw := pw_lt (by omega : e - 1 < e)
    have hlt_abs : Rat.abs (init.map (·.toRat)).sum < Rat.abs t.toRat := by grind
    rw [abs_lt_iff_rat] at hlt_abs
    by_cases ht0 : t.toRat < 0
    · rw [abs_of_nonpos (Rat.le_of_lt ht0)] at hlt_abs
      exact ⟨by grind, ⟨fun _ => ht0, fun _ => by grind⟩⟩
    · rw [abs_of_nonneg (Rat.not_lt.1 ht0)] at hlt_abs
      exact ⟨by grind, ⟨fun h => by grind, fun h => absurd h ht0⟩⟩

theorem good_length_le_aux (ps : List F64) :
    Good ps → ∀ t, ps.getLast? = some t → pw (-1074 + (ps.length - 1 : Int)) ≤ Rat.abs t.toRat := by
  induction ps using list_rev_ind with
  | h_nil => intro _ _ ht; cases ht
  | h_snoc init t ih =>
    intro hg t' ht'
    simp at ht'; subst ht'
    obtain ⟨htf, htz, hlast⟩ := good_split_last hg
    cases hinit : init.reverse with
    | nil =>
      have hi : init = [] := List.reverse_eq_nil_iff.1 hinit
      subst hi
      show pw (-1074 + ((([t] : List F64).length : Int) - 1)) ≤ Rat.abs t.toRat
      rw [show -1074 + ((([t] : List F64).length : Int) - 1) = -1074 by simp]
      exact abs_toRat_ge_tiny htf htz
    | cons a rrest =>
      have hi : init = rrest.reverse ++ [a] := by simpa using congrArg List.reverse hinit
      have hih := ih (good_of_append_left hg) a (by rw [hi]; simp)
      have h2lt := belowHalf_two_mul_lt (toRat_ne_zero htf htz) (hlast a (by rw [hi]; simp))
      have hpos : init.length ≥ 1 := by rw [hi]; simp
      have hexp : -1074 + (((init ++ [t]).length : Int) - 1) = (-1074 + ((init.length : Int) - 1)) + 1 := by
        simp; omega
      rw [hexp, pw_succ]
      grind

theorem good_length_le {ps : List F64} (hg : Good ps) : ps.length ≤ 2098 := by
  cases hrev : ps.reverse with
  | nil => have : ps = [] := List.reverse_eq_nil_iff.1 hrev; subst this; decide
  | cons t rrest =>
    have hp : ps = rrest.reverse ++ [t] := by simpa using congrArg List.reverse hrev
    have htf : t.isFinite = true := (good_split_last (by rwa [← hp])).1
    have hge := good_length_le_aux ps hg t (by rw [hp]; simp)
    have hlt : Rat.abs t.toRat < pw 1024 := by have := abs_toRat_lt htf; have := overflowLimit_lt_pow1024; grind
    have hlt_e : -1074 + ((ps.length : Int) - 1) < 1024 := pw_lt_pw_iff.1 (by grind)
    omega

/-! ## `fsumInner` invariant -/

private theorem min_isMult_add {a b : F64} {ea eb : Int}
    (ha : IsMult a.toRat ea) (hb : IsMult b.toRat eb) :
    IsMult (a.toRat + b.toRat) (min ea eb) :=
  isMult_add (isMult_mono ha (Int.min_le_left _ _)) (isMult_mono hb (Int.min_le_right _ _))

theorem fsumInner_inv (ps : List F64) :
    ∀ (x : F64) (acc : List F64),
      x.isFinite = true →
      Good acc.reverse →
      Good ps →
      (∀ a, acc.head? = some a →
        (x.isZero = false → BelowHalf a x) ∧ (∀ y, ps.head? = some y → BelowHalf a y)) →
      (fsumInner x ps acc).1.isFinite = false ∨
      (let (x', res) := fsumInner x ps acc
       x'.isFinite = true ∧
       Good res ∧
       (x'.isZero = false → Good (res ++ [x'])) ∧
       (res.map (·.toRat)).sum + x'.toRat =
         (acc.reverse.map (·.toRat)).sum + x.toRat + (ps.map (·.toRat)).sum ∧
       res.length ≤ acc.length + ps.length) := by
  induction ps with
  | nil =>
    intro x acc hx hacc _ hrel
    right
    refine ⟨hx, hacc, fun hnz => good_append_singleton hacc hx hnz (fun a ha => ?_), by simp [Rat.add_zero], by simp⟩
    have hh : acc.head? = some a := by
      have : acc.reverse.getLast? = acc.head? := by simp [List.getLast?_reverse]
      rw [← this]; exact ha
    exact (hrel a hh).1 hnz
  | cons y ys ih =>
    intro x acc hx hacc hps hrel
    have ⟨hyf, hyz⟩ := good_head hps
    have hys := good_tail hps
    simp only [fsumInner]
    have hlt_eq : F64.lt (F64.abs x) (F64.abs y) = decide (Rat.abs x.toRat < Rat.abs y.toRat) := by
      rw [lt_of_finite (by rw [abs_finite]; exact hx) (by rw [abs_finite]; exact hyf), abs_toRat, abs_toRat]
    rw [hlt_eq]
    let x1 := if Rat.abs x.toRat < Rat.abs y.toRat then y else x
    let y1 := if Rat.abs x.toRat < Rat.abs y.toRat then x else y
    have hswap : (if decide (Rat.abs x.toRat < Rat.abs y.toRat) = true then (y, x) else (x, y)) = (x1, y1) := by
      dsimp only [x1, y1]; by_cases h : Rat.abs x.toRat < Rat.abs y.toRat <;> simp [h]
    rw [hswap]
    have hx1f : x1.isFinite = true := by dsimp only [x1]; split <;> assumption
    have hy1f : y1.isFinite = true := by dsimp only [y1]; split <;> assumption
    have hle : Rat.abs y1.toRat ≤ Rat.abs x1.toRat := by
      dsimp only [x1, y1]; by_cases h : Rat.abs x.toRat < Rat.abs y.toRat <;> simp [h] <;> grind
    have hsum_xy : x1.toRat + y1.toRat = x.toRat + y.toRat := by
      dsimp only [x1, y1]; by_cases h : Rat.abs x.toRat < Rat.abs y.toRat <;> simp [h] <;> grind
    have hy1_le_y : Rat.abs y1.toRat ≤ Rat.abs y.toRat := by
      dsimp only [y1]; by_cases h : Rat.abs x.toRat < Rat.abs y.toRat <;> simp [h] <;> grind
    let hi := F64.add x1 y1
    let yr := F64.sub hi x1
    let lo := F64.sub y1 yr
    by_cases hhif : hi.isFinite = true
    · obtain ⟨hyrf, hlof, hyrv, hhi_lo, hlo_le⟩ := fastTwoSum_exact hx1f hy1f hle hhif
      change lo.isFinite = true at hlof
      change hi.toRat + lo.toRat = x1.toRat + y1.toRat at hhi_lo
      change Rat.abs lo.toRat ≤ Rat.abs y1.toRat at hlo_le
      have hlo_eq_c0 : (!F64.eq lo c0) = (!lo.isZero) := by rw [eq_c0_iff]
      rw [hlo_eq_c0]
      have hhi_eq_ofRat : x1.toRat + y1.toRat ≠ 0 → hi = ofRat (x1.toRat + y1.toRat) := by
        intro hne; dsimp only [hi]; rw [add_of_finite hx1f hy1f, ite_eq_right hne]
      have hhi_nz_of_lo_nz : lo.isZero = false → hi.isZero = false ∧ x1.toRat + y1.toRat ≠ 0 := by
        intro hloz
        have hlo_ne := toRat_ne_zero hlof hloz
        have hsum_ne : x1.toRat + y1.toRat ≠ 0 := by
          intro h0
          have hhi0 : hi.toRat = 0 := by
            dsimp only [hi]; rw [add_of_finite hx1f hy1f, ite_eq_left h0, zero_toRat]
          grind
        have hhi_nz : hi.isZero = false := by
          cases hz : hi.isZero
          · rfl
          · exfalso
            have hx1_nz : x1.isZero = false := by
              cases h : x1.isZero
              · rfl
              · have := toRat_of_isZero h
                rw [this, abs_of_nonneg (a := (0 : Rat)) (by decide)] at hle
                have := abs_le_zero hle; grind
            have hle_y1 : Rat.abs lo.toRat ≤ Rat.abs y1.toRat := hlo_le
            -- Actually if hi = 0, then x1 + y1 = lo, impossible since x1.toRat + y1.toRat ≠ 0 and ofRat is nonzero on grid!
            obtain ⟨Zx, hZx⟩ := toRat_grid x1 hx1f
            obtain ⟨Zy, hZy⟩ := toRat_grid y1 hy1f
            have hZne : Zx + Zy ≠ 0 := by
              intro h0; apply hsum_ne; rw [hZx, hZy, ← Rat.add_mul, ← Rat.intCast_add, h0]; simp
            have hnz' := ofRat_ne_zero_of_grid (q := x1.toRat + y1.toRat) (by rw [hZx, hZy, ← Rat.add_mul, ← Rat.intCast_add]) hZne
            rw [← hhi_eq_ofRat hsum_ne, hz] at hnz'; cases hnz'
        exact ⟨hhi_nz, hsum_ne⟩
      have hacc_min : ∀ a, acc.head? = some a →
          ∃ e, IsMult (x1.toRat + y1.toRat) e ∧ Rat.abs a.toRat < pw (e - 1) := by
        intro a ha
        have ⟨hax, hay⟩ := hrel a ha
        have hy_bh : BelowHalf a y := hay y rfl
        by_cases hxz : x.isZero = true
        · obtain ⟨ey, hmy, hya⟩ := hy_bh
          refine ⟨ey, ?_, hya⟩
          rw [hsum_xy, toRat_of_isZero hxz, Rat.zero_add]; exact hmy
        · have hxz' : x.isZero = false := by cases h : x.isZero; rfl; exact absurd h hxz
          obtain ⟨ex, hmx, hxa⟩ := hax hxz'
          obtain ⟨ey, hmy, hya⟩ := hy_bh
          refine ⟨min ex ey, ?_, ?_⟩
          · rw [hsum_xy]; exact min_isMult_add hmx hmy
          · by_cases hle_e : ex ≤ ey
            · rw [Int.min_eq_left hle_e]; exact hxa
            · rw [Int.min_eq_right (by omega)]; exact hya
      have hhi_below : ∀ a, acc.head? = some a → BelowHalf a hi := by
        intro a ha
        obtain ⟨e, hme, hae⟩ := hacc_min a ha
        by_cases hsum0 : x1.toRat + y1.toRat = 0
        · have hhi0 : hi.toRat = 0 := by
            dsimp only [hi]; rw [add_of_finite hx1f hy1f, ite_eq_left hsum0, zero_toRat]
          exact ⟨e, by rw [hhi0]; exact isMult_zero e, hae⟩
        · have hhie := hhi_eq_ofRat hsum0
          have hhi_of : (ofRat (x1.toRat + y1.toRat)).isFinite = true := by rwa [← hhie]
          exact ⟨e, by rw [hhie]; exact isMult_ofRat hme hhi_of, hae⟩
      have hacc_ys : ∀ a z, acc.head? = some a → ys.head? = some z → BelowHalf a z := by
        intro a z ha hz
        cases ys with
        | nil => cases hz
        | cons z' zs =>
          simp at hz; subst hz
          exact belowHalf_trans (toRat_ne_zero hyf hyz) ((hrel a ha).2 y rfl) (good_head_below hps)
      cases hloz : lo.isZero
      · -- `lo ≠ 0`: push `lo` onto `acc`.
        simp only [Bool.not_false, ite_true]
        have ⟨hhi_nz, hsum_ne⟩ := hhi_nz_of_lo_nz hloz
        have hlo_bh_acc : ∀ a, acc.head? = some a → BelowHalf a lo := by
          intro a ha
          obtain ⟨e, hme, hae⟩ := hacc_min a ha
          have hhie := hhi_eq_ofRat hsum_ne
          have hhi_of : (ofRat (x1.toRat + y1.toRat)).isFinite = true := by rwa [← hhie]
          have hhi_m : IsMult hi.toRat e := by rw [hhie]; exact isMult_ofRat hme hhi_of
          have hlo_m : IsMult lo.toRat e := by
            rw [show lo.toRat = (x1.toRat + y1.toRat) - hi.toRat by grind]
            exact isMult_sub hme hhi_m
          exact ⟨e, hlo_m, hae⟩
        have hacc' : Good (lo :: acc).reverse := by
          rw [List.reverse_cons]
          apply good_append_singleton hacc hlof hloz
          intro a ha
          have hh : acc.head? = some a := by rw [← List.getLast?_reverse]; exact ha
          exact hlo_bh_acc a hh
        have hrel' : ∀ a, (lo :: acc).head? = some a →
            (hi.isZero = false → BelowHalf a hi) ∧ (∀ z, ys.head? = some z → BelowHalf a z) := by
          intro a ha; simp at ha; subst ha
          refine ⟨fun _ => belowHalf_of_ofRat hhif hhi_nz (toRat_ne_zero hlof hloz)
            (by rw [hhi_lo]; exact hhi_eq_ofRat hsum_ne), fun z hz => ?_⟩
          cases ys with
          | nil => cases hz
          | cons z' zs =>
            simp at hz; subst hz
            exact belowHalf_of_abs_le (by grind : Rat.abs lo.toRat ≤ Rat.abs y.toRat) (good_head_below hps)
        rcases ih hi (lo :: acc) hhif hacc' hys hrel' with hnf | hok
        · left; exact hnf
        · right
          rcases hres : fsumInner hi ys (lo :: acc) with ⟨x', res⟩
          rw [hres] at hok; dsimp only at hok ⊢
          refine ⟨hok.1, hok.2.1, hok.2.2.1, ?_, ?_⟩
          · rw [hok.2.2.2.1, List.reverse_cons, List.map_append, List.sum_append,
                List.map_singleton, List.sum_singleton, List.map_cons, List.sum_cons]
            grind
          · have := hok.2.2.2.2; simp at this ⊢; omega
      · -- `lo = 0`: do not push `lo`.
        simp only [Bool.not_true, Bool.false_eq_true, ite_false]
        have hrel' : ∀ a, acc.head? = some a →
            (hi.isZero = false → BelowHalf a hi) ∧ (∀ z, ys.head? = some z → BelowHalf a z) :=
          fun a ha => ⟨fun _ => hhi_below a ha, fun z hz => hacc_ys a z ha hz⟩
        rcases ih hi acc hhif hacc hys hrel' with hnf | hok
        · left; exact hnf
        · right
          rcases hres : fsumInner hi ys acc with ⟨x', res⟩
          rw [hres] at hok; dsimp only at hok ⊢
          have hlo0 : lo.toRat = 0 := toRat_of_isZero hloz
          refine ⟨hok.1, hok.2.1, hok.2.2.1, ?_, ?_⟩
          · rw [hok.2.2.2.1, List.map_cons, List.sum_cons]; grind
          · have := hok.2.2.2.2; simp at this ⊢; omega
    · left
      have hhinf : hi.isFinite = false := by cases h : hi.isFinite; rfl; exact absurd h hhif
      exact fsumInner_nonfinite ys _ hi hhinf

/-! ## `fsumStep` and `foldlM` invariant -/

def FsumInv (st : FsumSt) (S : Rat) : Prop :=
  Good st.p ∧ (st.p.map (·.toRat)).sum = S ∧ st.special_sum = c0 ∧
  st.p.length ≤ st.m ∧ 32 ≤ st.m ∧ st.m ≤ 4194

theorem fsumStep_inv {st : FsumSt} {S : Rat} {x : F64}
    (hinv : FsumInv st S) (hx : x.isFinite = true) :
    fsumStep st x = .error (.overflowError "intermediate overflow in fsum") ∨
    ∃ st', fsumStep st x = .ok st' ∧ FsumInv st' (S + x.toRat) := by
  obtain ⟨hg, hsum, hsp, hlen, hm_lo, hm_hi⟩ := hinv
  have hinner := fsumInner_inv st.p x [] hx trivial hg (fun _ ha => nomatch ha)
  unfold fsumStep
  rcases hres : fsumInner x st.p [] with ⟨x', ps⟩
  rw [hres] at hinner; dsimp only at hinner ⊢
  rcases hinner with hnf | ⟨hx'f, hgps, hgapp, hsum', hlen'⟩
  · have hxz : isZeroC x' = false := by
      rw [isZeroC_eq]; cases hz : x'.isZero
      · rfl
      · rw [isFinite_of_isZero hz] at hnf; cases hnf
    simp [hxz, hnf, hx]
  · simp only [List.reverse_nil, List.map_nil, List.sum_nil, List.length_nil, Rat.zero_add,
      Nat.zero_add] at hsum' hlen'
    right
    rw [isZeroC_eq]
    cases hxz : x'.isZero
    · simp only [Bool.not_false, ite_true, hx'f, Bool.not_true, Bool.false_eq_true, ite_false]
      have hg_next : Good (ps ++ [x']) := hgapp hxz
      have hlen_next : ps.length + 1 ≤ 2098 := by
        have := good_length_le hg_next; simpa using this
      have hsum_next : ((ps ++ [x']).map (·.toRat)).sum = S + x.toRat := by
        rw [List.map_append, List.sum_append, List.map_singleton, List.sum_singleton, hsum', hsum]; grind
      by_cases hgrow : st.m ≤ ps.length
      · have hm_le : st.m ≤ 2097 := by omega
        have hre : _fsum_realloc ps.length st.m = some (st.m + st.m) := by
          unfold _fsum_realloc
          have h1 : ps.length < st.m + st.m := by omega
          have h2 : st.m + st.m < (2 ^ 63 - 1) / 8 := by omega
          simp [h1, h2]
        rw [if_pos hgrow, hre]
        refine ⟨{ st with p := ps ++ [x'], m := st.m + st.m }, rfl,
          hg_next, hsum_next, hsp, ?_, ?_, ?_⟩
        · dsimp only; simp; omega
        · dsimp only; omega
        · dsimp only; omega
      · rw [if_neg hgrow]
        refine ⟨{ st with p := ps ++ [x'] }, rfl,
          hg_next, hsum_next, hsp, ?_, hm_lo, hm_hi⟩
        dsimp only; simp; omega
    · simp only [Bool.not_true, Bool.false_eq_true, ite_false]
      have hx'0 : x'.toRat = 0 := toRat_of_isZero hxz
      refine ⟨{ st with p := ps }, rfl, hgps, ?_, hsp, ?_, hm_lo, hm_hi⟩
      · dsimp only; rw [← hsum]; grind
      · dsimp only; omega

theorem fold_fsum_inv (xs : List F64) :
    ∀ (st : FsumSt) (S : Rat),
      xs.all (·.isFinite) = true → FsumInv st S →
      (xs.map Arg.float).foldlM fsumF st = .error (.overflowError "intermediate overflow in fsum") ∨
      ∃ st', (xs.map Arg.float).foldlM fsumF st = .ok st' ∧ FsumInv st' (S + (xs.map (·.toRat)).sum) := by
  induction xs with
  | nil =>
    intro st S _ hinv
    right; exact ⟨st, rfl, by simpa [Rat.add_zero] using hinv⟩
  | cons x xs ih =>
    intro st S hall hinv
    simp only [List.all_cons, Bool.and_eq_true] at hall
    simp only [List.map_cons, List.foldlM_cons, fsumF, assignDouble, bind, Except.bind]
    rcases fsumStep_inv hinv hall.1 with herr | ⟨st1, hok, hinv1⟩
    · left; rw [herr]
    · rw [hok]
      rcases ih st1 (S + x.toRat) hall.2 hinv1 with herr | ⟨st', hok', hinv'⟩
      · left; exact herr
      · right; refine ⟨st', hok', ?_⟩
        rw [List.sum_cons]; rwa [show S + x.toRat + (xs.map (·.toRat)).sum = S + (x.toRat + (xs.map (·.toRat)).sum) by grind] at hinv'

/-! ## `fsumTop` and `fsumEnd` correctness -/

private theorem abs_add_lt_overflowLimit_of_below {x y : F64}
    (hx : x.isFinite = true) (hxz : x.isZero = false) (hb : BelowHalf y x) :
    Rat.abs (x.toRat + y.toRat) < overflowLimit := by
  obtain ⟨e, hme, hlt_y⟩ := hb
  have htri := abs_triangle x.toRat y.toRat
  have hlim_eq : overflowLimit = pw 1024 - pw 970 := by
    unfold overflowLimit
    have h1 : pw 1024 = ((2 ^ 54 : Nat) : Rat) * pw 970 := by rw [← pw_natCast, ← pw_add]; congr 1
    have h2 : ((2 ^ 54 - 1 : Nat) : Rat) + 1 = ((2 ^ 54 : Nat) : Rat) := by
      exact_mod_cast (by decide : (2 ^ 54 - 1 : Nat) + 1 = 2 ^ 54)
    grind
  by_cases he : e ≤ 971
  · have h2 : pw (e - 1) ≤ pw 970 := pw_le (by omega)
    have h3 : Rat.abs x.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
      rw [abs_toRat_eq hx]
      have hm : (x.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) :=
        Rat.natCast_le_natCast.2 (by have := mant_lt x; omega)
      have hle := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt (pw_pos x.lsbExp))
      have hle2 := Rat.mul_le_mul_of_nonneg_left (pw_le (lsbExp_le x hx)) (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
      grind
    have h4 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 + pw 970 = overflowLimit := by
      unfold overflowLimit
      rw [show pw 971 = 2 * pw 970 from pw_succ 970]
      have hc : ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 = ((2 ^ 54 - 1 : Nat) : Rat) := by
        exact_mod_cast (by decide : (2 ^ 53 - 1 : Nat) * 2 + 1 = 2 ^ 54 - 1)
      grind
    grind
  · have ht_lt1024 : Rat.abs x.toRat < pw 1024 := by
      have := abs_toRat_lt hx; have := overflowLimit_lt_pow1024; grind
    have ht_le : Rat.abs x.toRat ≤ pw 1024 - pw e :=
      isMult_abs_le_sub hme (toRat_ne_zero hx hxz) ht_lt1024
    have h2pw : pw e = 2 * pw (e - 1) := by
      have hs := pw_succ (e - 1); rwa [show e - 1 + 1 = e by omega] at hs
    have hpw_ge : pw 970 ≤ pw (e - 1) := pw_le (by omega)
    grind

theorem fsumTop_inv (rest : List F64) :
    ∀ (x lo0 : F64),
      x.isFinite = true → x.isZero = false → lo0.isFinite = true → lo0.isZero = true →
      Good (rest.reverse ++ [x]) →
      let (hi, lo, below) := fsumTop rest x lo0
      hi.isFinite = true ∧ hi.isZero = false ∧ lo.isFinite = true ∧
      Good below.reverse ∧
      hi.toRat + lo.toRat + (below.map (·.toRat)).sum = x.toRat + (rest.map (·.toRat)).sum ∧
      (below = [] → hi = ofRat (hi.toRat + lo.toRat)) ∧
      (∀ pn1 tl, below = pn1 :: tl →
        lo.isZero = false ∧ hi = ofRat (hi.toRat + lo.toRat) ∧ BelowHalf pn1 lo) := by
  induction rest with
  | nil =>
    intro x lo0 hx hxz hlo0f hlo0z _
    simp only [fsumTop, List.reverse_nil, List.map_nil, List.sum_nil, Rat.add_zero]
    have h0 : lo0.toRat = 0 := toRat_of_isZero hlo0z
    refine ⟨hx, hxz, hlo0f, trivial, by grind, ?_, fun _ _ h => nomatch h⟩
    intro _
    rw [h0, Rat.add_zero, ofRat_toRat hx hxz]
  | cons y ys ih =>
    intro x lo0 hx hxz _ _ hg
    have hg_rev : Good (ys.reverse ++ [y, x]) := by simpa [List.reverse_cons, List.append_assoc] using hg
    have hg_y : Good (ys.reverse ++ [y]) := good_of_append_left (by simpa [List.append_assoc] using hg_rev)
    obtain ⟨hyf, hyz, hy_last⟩ := good_split_last hg_y
    have hbx : BelowHalf y x := by
      have ⟨_, _, hl⟩ := good_split_last (xs := ys.reverse ++ [y]) (t := x) (by simpa [List.append_assoc] using hg_rev)
      exact hl y (by simp)
    have hxy_lim := abs_add_lt_overflowLimit_of_below hx hxz hbx
    have hle : Rat.abs y.toRat ≤ Rat.abs x.toRat := by
      have := belowHalf_two_mul_lt (toRat_ne_zero hx hxz) hbx; have := abs_nonneg y.toRat; grind
    have hxy_ne : x.toRat + y.toRat ≠ 0 := by
      have := belowHalf_two_mul_lt (toRat_ne_zero hx hxz) hbx
      have htri := abs_rev_triangle x.toRat y.toRat
      have := abs_nonneg y.toRat
      intro h0; rw [h0, abs_of_nonneg (a := (0 : Rat)) (by decide)] at htri; grind
    let hi := F64.add x y
    let yr := F64.sub hi x
    let lo := F64.sub y yr
    have hhi_eq : hi = ofRat (x.toRat + y.toRat) := by dsimp only [hi]; rw [add_of_finite hx hyf, ite_eq_right hxy_ne]
    have hhif : hi.isFinite = true := by rw [hhi_eq]; exact (ofRat_isFinite _).2 hxy_lim
    have hhi_nz : hi.isZero = false := by
      obtain ⟨Zx, hZx⟩ := toRat_grid x hx
      obtain ⟨Zy, hZy⟩ := toRat_grid y hyf
      have hZne : Zx + Zy ≠ 0 := by
        intro h0; apply hxy_ne; rw [hZx, hZy, ← Rat.add_mul, ← Rat.intCast_add, h0]; simp
      rw [hhi_eq]
      exact ofRat_ne_zero_of_grid (q := x.toRat + y.toRat) (by rw [hZx, hZy, ← Rat.add_mul, ← Rat.intCast_add]) hZne
    obtain ⟨_, hlof, _, hhi_lo, _⟩ := fastTwoSum_exact hx hyf hle hhif
    change lo.isFinite = true at hlof
    change hi.toRat + lo.toRat = x.toRat + y.toRat at hhi_lo
    simp only [fsumTop, eq_c0_iff]
    cases hloz : lo.isZero
    · -- `lo ≠ 0`: stop immediately.
      simp only [Bool.not_false, ite_true]
      have hgs : Good ys.reverse := good_of_append_left hg_y
      refine ⟨hhif, hhi_nz, hlof, hgs, by rw [List.map_cons, List.sum_cons]; grind, ?_, ?_⟩
      · intro hnil; rw [hhi_lo]; exact hhi_eq
      · intro pn1 tl hcons
        refine ⟨hloz, by rw [hhi_lo]; exact hhi_eq, ?_⟩
        have hbpn : BelowHalf pn1 y := hy_last pn1 (by rw [hcons]; simp)
        obtain ⟨ey, hmy, hpn_lt⟩ := hbpn
        obtain ⟨ex, hmx, hy_lt⟩ := hbx
        have hye : pw ey ≤ Rat.abs y.toRat := isMult_abs_ge hmy (toRat_ne_zero hyf hyz)
        have he_lt : ey < ex := pw_lt_pw_iff.1 (by have := pw_lt (by omega : ex - 1 < ex); grind)
        have hsum_m : IsMult (x.toRat + y.toRat) ey := isMult_add (isMult_mono hmx (by omega)) hmy
        have hhi_m : IsMult hi.toRat ey := by rw [hhi_eq]; exact isMult_ofRat hsum_m (by rwa [← hhi_eq])
        have hlo_m : IsMult lo.toRat ey := by
          rw [show lo.toRat = (x.toRat + y.toRat) - hi.toRat by grind]
          exact isMult_sub hsum_m hhi_m
        exact ⟨ey, hlo_m, hpn_lt⟩
    · -- `lo = 0`: continue with `hi`.
      simp only [Bool.not_true, Bool.false_eq_true, ite_false]
      have hlo0 : lo.toRat = 0 := toRat_of_isZero hloz
      have hhi_val : hi.toRat = x.toRat + y.toRat := by grind
      have hg_next : Good (ys.reverse ++ [hi]) := by
        apply good_append_singleton (good_of_append_left hg_y) hhif hhi_nz
        intro z hz
        have hbz : BelowHalf z y := hy_last z hz
        obtain ⟨ey, hmy, hzy⟩ := hbz
        obtain ⟨ex, hmx, hyx⟩ := hbx
        have hye : pw ey ≤ Rat.abs y.toRat := isMult_abs_ge hmy (toRat_ne_zero hyf hyz)
        have he_lt : ey < ex := pw_lt_pw_iff.1 (by have := pw_lt (by omega : ex - 1 < ex); grind)
        have hsum_m : IsMult (x.toRat + y.toRat) ey := isMult_add (isMult_mono hmx (by omega)) hmy
        exact ⟨ey, by rw [hhi_val]; exact hsum_m, hzy⟩
      have hih := ih hi lo hhif hhi_nz hlof hloz hg_next
      rcases hres : fsumTop ys hi lo with ⟨hi', lo', below'⟩
      rw [hres] at hih; dsimp only at hih ⊢
      refine ⟨hih.1, hih.2.1, hih.2.2.1, hih.2.2.2.1, ?_, hih.2.2.2.2.2.1, hih.2.2.2.2.2.2⟩
      rw [hih.2.2.2.2.1, List.map_cons, List.sum_cons]; grind

private theorem mul_c2_exact {lo : F64} (hlof : lo.isFinite = true) (hloz : lo.isZero = false)
    (hle : Rat.abs lo.toRat ≤ pw 970) :
    (F64.mul lo c2).isFinite = true ∧ (F64.mul lo c2).toRat = 2 * lo.toRat := by
  obtain ⟨hc2f, hc2v⟩ := c2_val
  have hle_exp : lo.lsbExp ≤ 970 := by
    have := abs_toRat_eq hlof
    have h1 : (1 : Rat) ≤ (lo.mant : Rat) := by exact_mod_cast mant_pos_of_not_zero hloz
    have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos lo.lsbExp))
    rw [Rat.one_mul] at h2
    exact pw_le_pw_iff.1 (by grind)
  have hmul_eq : lo.toRat * c2.toRat = 2 * lo.toRat := by rw [hc2v]; grind
  have hrep : Rep binary64 (lo.toRat * c2.toRat) := by
    rw [hmul_eq]
    have hm : IsMult (2 * lo.toRat) (lo.lsbExp + 1) := by
      obtain ⟨k, hk⟩ := isMult_toRat hlof
      exact ⟨k, by rw [hk, pw_succ]; grind⟩
    have hlt53 : Rat.abs (2 * lo.toRat) < ((2 ^ 53 : Nat) : Rat) * pw (lo.lsbExp + 1) := by
      rw [Rat.mul_comm 2 lo.toRat, abs_mul_pos _ (by decide : (0 : Rat) < 2)]
      have h1 := abs_toRat_lt_pw53 hlof
      rw [pw_succ]; grind
    exact rep_of_isMult hm (by have := lsbExp_ge lo; omega) hlt53
  have hlim : Rat.abs (lo.toRat * c2.toRat) < overflowLimit := by
    rw [hmul_eq, show Rat.abs (2 * lo.toRat) = 2 * Rat.abs lo.toRat by
      have := abs_mul_pos lo.toRat (by decide : (0 : Rat) < 2); grind]
    have hpw : pw 971 = 2 * pw 970 := pw_succ 970
    have hlt : pw 971 < overflowLimit := by
      unfold overflowLimit; rw [hpw]
      have hc : (2 : Rat) < ((2 ^ 54 - 1 : Nat) : Rat) := by exact_mod_cast (by decide : 2 < 2 ^ 54 - 1)
      exact Rat.mul_lt_mul_of_pos_right hc (pw_pos 970)
    grind
  have := mul_exact hlof hc2f hrep hlim
  rwa [hmul_eq] at this

private theorem sub_inf_fin_not_finite {x y : F64} (hx : x.isInf = true) (hy : y.isFinite = true) :
    (F64.sub x y).isFinite = false := by
  unfold F64.sub F64.add
  have hny : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
  have hxnf : x.isFinite = false := by
    cases h : x.isFinite
    · rfl
    · rw [isInf_false_of_finite h] at hx; cases hx
  simp [not_nan_of_inf hx, isNaN_false_of_finite hny, hx, hxnf, isInf_false_of_finite hny]

private theorem eq_fin_inf_false {y z : F64} (hy : y.isFinite = true) (hz : z.isFinite = false) :
    F64.eq y z = false := by
  unfold F64.eq
  rcases classify z with h | h | h
  · rw [hz] at h; cases h
  · simp [isNaN_false_of_finite hy, not_nan_of_inf h, isInf_false_of_finite hy, h]
  · simp [h]

private theorem stepDir_rep (hi : F64) (sameSign : Bool) : Rep binary64 (stepDir hi sameSign) := by
  have hm : IsMult (stepDir hi sameSign) (ulpDir hi sameSign) := by
    unfold stepDir sgn
    cases sameSign <;> cases hi.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
    · exact ⟨-1, by grind⟩
    · exact ⟨1, by grind⟩
    · exact ⟨1, by grind⟩
    · exact ⟨-1, by grind⟩
  apply rep_of_isMult hm (ulpDir_ge hi sameSign)
  rw [abs_stepDir]
  have h1 : (1 : Rat) < ((2 ^ 53 : Nat) : Rat) := by exact_mod_cast (by decide : 1 < 2 ^ 53)
  have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (ulpDir hi sameSign))
  rwa [Rat.one_mul] at h2

theorem fsumEnd_correct {st : FsumSt} {S : Rat} (hinv : FsumInv st S) :
    match fsumEnd st with
    | .ok r => (S ≠ 0 → r = F64.ofRat S) ∧ (S = 0 → r.isZero = true)
    | .error _ => False := by
  obtain ⟨hg, hsum, hsp, _, _, _⟩ := hinv
  unfold fsumEnd
  rw [hsp, isZeroC_eq]
  have hc0z : c0.isZero = true := by decide +kernel
  simp only [hc0z, Bool.not_true, Bool.false_eq_true, ite_false]
  cases hrev : st.p.reverse with
  | nil =>
    have hp : st.p = [] := List.reverse_eq_nil_iff.1 hrev
    have hS0 : S = 0 := by rw [← hsum, hp]; simp
    exact ⟨fun hne => absurd hS0 hne, fun _ => hc0z⟩
  | cons top rest =>
    have hp : st.p = rest.reverse ++ [top] := by simpa using congrArg List.reverse hrev
    have hgp : Good (rest.reverse ++ [top]) := by rwa [← hp]
    obtain ⟨htopf, htopz, _⟩ := good_split_last hgp
    have ⟨hSne, _⟩ := good_sign_dom hgp
    rw [← hp, hsum] at hSne
    have hSlim : Rat.abs S < overflowLimit := by rw [← hsum]; exact good_sum_lt_overflowLimit hg
    have htop_inv := fsumTop_inv rest top c0 htopf htopz (zero_isFinite false) hc0z hgp
    have hS_eq : S = top.toRat + (rest.map (·.toRat)).sum := by
      rw [← hsum, hp, List.map_append, List.sum_append, List.map_singleton, List.sum_singleton]
      have hrm : (rest.reverse.map (·.toRat)).sum = (rest.map (·.toRat)).sum := by
        rw [List.map_reverse, List.sum_reverse]
      grind
    rcases htop : fsumTop rest top c0 with ⟨hi, lo, below⟩
    dsimp only
    rw [htop] at htop_inv ⊢; dsimp only at htop_inv ⊢
    obtain ⟨hhif, hhinz, hlof, hg_below, htop_sum, hnil_eq, hcons_eq⟩ := htop_inv
    cases hbelow : below with
    | nil =>
      refine ⟨fun _ => ?_, fun h0 => absurd h0 hSne⟩
      rw [hbelow, List.map_nil, List.sum_nil, Rat.add_zero] at htop_sum
      rw [hS_eq, ← htop_sum]; exact hnil_eq hbelow
    | cons pn1 tl =>
      obtain ⟨hloz, hhi_eq, hbpn⟩ := hcons_eq pn1 tl hbelow
      rw [hbelow] at hg_below htop_sum
      have hS_decomp : S = hi.toRat + (lo.toRat + ((pn1 :: tl).map (·.toRat)).sum) := by grind
      let rem := ((pn1 :: tl).map (·.toRat)).sum
      change S = hi.toRat + (lo.toRat + rem) at hS_decomp
      have hSlim' : Rat.abs (hi.toRat + (lo.toRat + rem)) < overflowLimit := by rw [← hS_decomp]; exact hSlim
      have hrem_facts : rem ≠ 0 ∧ (rem < 0 ↔ pn1.toRat < 0) ∧
          ∃ ey, IsMult lo.toRat ey ∧ Rat.abs rem < pw (ey - 1) := by
        have hgr : Good (tl.reverse ++ [pn1]) := by simpa using hg_below
        have ⟨hrem_ne, hrem_sgn⟩ := good_sign_dom hgr
        have hrm : ((tl.reverse ++ [pn1]).map (·.toRat)).sum = rem := by
          dsimp only [rem]
          rw [show tl.reverse ++ [pn1] = (pn1 :: tl).reverse by simp, List.map_reverse, List.sum_reverse]
        rw [hrm] at hrem_ne hrem_sgn
        obtain ⟨ey, hmey, hpn_lt⟩ := hbpn
        have hrem_lt : Rat.abs rem < pw (ey - 1) := by
          have := good_abs_sum_lt hgr (Or.inr ⟨pn1, by simp, hpn_lt⟩)
          rwa [hrm] at this
        exact ⟨hrem_ne, hrem_sgn, ey, hmey, hrem_lt⟩
      obtain ⟨hrem_ne, hrem_sgn, ey, hmey, hrem_lt⟩ := hrem_facts
      have hlo_ne := toRat_ne_zero hlof hloz
      have hpn_fin_nz : pn1.isFinite = true ∧ pn1.isZero = false := by
        have hgr : Good (tl.reverse ++ [pn1]) := by simpa using hg_below
        exact ⟨(good_split_last hgr).1, (good_split_last hgr).2.1⟩
      have hpn_ne := toRat_ne_zero hpn_fin_nz.1 hpn_fin_nz.2
      let sameSign := decide ((hi.toRat < 0) = (lo.toRat < 0))
      let u := ulpDir hi sameSign
      have hdir := stepDir_dir_of_sameSign hhif hhinz hlo_ne
      change (0 < stepDir hi sameSign ∧ 0 < lo.toRat) ∨ (stepDir hi sameSign < 0 ∧ lo.toRat < 0) at hdir
      have hbound := ofRat_err_bound hhif hhinz hlo_ne hhi_eq
      change Rat.abs lo.toRat ≤ pw (u - 1) ∧
        (hi.mant = 2 ^ 53 - 1 ∧ hi.lsbExp = 971 ∧ sameSign = true → Rat.abs lo.toRat < pw (u - 1)) ∧
        (hi.mant % 2 = 1 → Rat.abs lo.toRat < pw (u - 1)) at hbound
      have hu_le : u ≤ 971 := ulpDir_le hi hhif sameSign
      have hlo_le_970 : Rat.abs lo.toRat ≤ pw 970 := by
        have := pw_le (by omega : u - 1 ≤ 970); grind
      have h2pw : pw u = 2 * pw (u - 1) := by
        have hs := pw_succ (u - 1); rwa [show u - 1 + 1 = u by omega] at hs
      have hrem_lt_lo : Rat.abs rem < Rat.abs lo.toRat := by
        have hge := isMult_abs_ge hmey hlo_ne
        have := pw_lt (by omega : ey - 1 < ey); grind
      have hdir_δ : (0 < stepDir hi sameSign ∧ 0 < lo.toRat + rem) ∨
          (stepDir hi sameSign < 0 ∧ lo.toRat + rem < 0) := by
        rcases hdir with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · left; refine ⟨h1, ?_⟩
          rw [abs_lt_iff_rat, abs_of_nonneg (Rat.le_of_lt h2)] at hrem_lt_lo; grind
        · right; exact ⟨h1, by rw [abs_lt_iff_rat, abs_of_nonpos (Rat.le_of_lt h2)] at hrem_lt_lo; grind⟩
      have hguard_eq : ((F64.lt lo c0 && F64.lt pn1 c0) || (F64.lt c0 lo && F64.lt c0 pn1)) =
          decide ((lo.toRat < 0) = (pn1.toRat < 0)) := by
        rw [show c0 = zero false from rfl,
            lt_of_finite hlof (zero_isFinite false), lt_of_finite hpn_fin_nz.1 (zero_isFinite false),
            lt_of_finite (zero_isFinite false) hlof, lt_of_finite (zero_isFinite false) hpn_fin_nz.1,
            zero_toRat]
        by_cases h1 : lo.toRat < 0
        · by_cases h2 : pn1.toRat < 0
          · simp [h1, h2]
          · simp [h1, h2, (by grind : ¬ 0 < lo.toRat)]
        · by_cases h2 : pn1.toRat < 0
          · simp [h1, h2, (by grind : ¬ 0 < pn1.toRat)]
          · simp [h1, h2, (by grind : 0 < lo.toRat), (by grind : 0 < pn1.toRat)]
      have hguard_rem : decide ((lo.toRat < 0) = (pn1.toRat < 0)) =
          decide ((lo.toRat < 0) = (rem < 0)) := by
        simp [hrem_sgn]
      dsimp only
      rw [hguard_eq, hguard_rem]
      by_cases hlt_half : Rat.abs lo.toRat < pw (u - 1)
      · -- Strictly below half ULP: result is always `hi` and `ofRat S = hi`.
        have hδ_lt_half : Rat.abs (lo.toRat + rem) < pw (u - 1) := by
          have hlo_sub := isMult_abs_le_sub hmey hlo_ne hlt_half
          have htri := abs_triangle lo.toRat rem
          have hpw := pw_lt (by omega : ey - 1 < ey)
          grind
        have hofRat_hi : ofRat S = hi := by
          rw [hS_decomp]; exact ofRat_eq_of_lt_half hhif hhinz hdir_δ hδ_lt_half hSlim'
        by_cases hmatch : (lo.toRat < 0) = (rem < 0)
        · simp only [hmatch, decide_true, ite_true]
          obtain ⟨hyf, hyv⟩ := mul_c2_exact hlof hloz hlo_le_970
          let y := F64.mul lo c2
          let x := F64.add hi y
          let yr := F64.sub x hi
          have hy_lt_u : Rat.abs y.toRat < pw u := by
            rw [hyv, show Rat.abs (2 * lo.toRat) = 2 * Rat.abs lo.toRat by
              have := abs_mul_pos lo.toRat (by decide : (0 : Rat) < 2); grind]
            grind
          have hneq : F64.eq y yr = false := by
            cases hxf : x.isFinite
            · have hyr_nf : yr.isFinite = false := by
                rcases classify x with h | h | h
                · rw [hxf] at h; cases h
                · exact sub_inf_fin_not_finite h hhif
                · exfalso
                  have hxeq : x = if hi.toRat + y.toRat = 0 then zero (hi.sign && y.sign) else ofRat (hi.toRat + y.toRat) :=
                    add_of_finite hhif hyf
                  by_cases h0 : hi.toRat + y.toRat = 0
                  · rw [hxeq, ite_eq_left h0, zero_isFinite] at hxf; cases hxf
                  · rw [hxeq, ite_eq_right h0, ofRat_isNaN] at h; cases h
              exact eq_fin_inf_false hyf hyr_nf
            · have hx_ne : hi.toRat + y.toRat ≠ 0 := by
                intro h0
                -- impossible if |y| < pw u <= |hi| unless hi.mant=2^52 sameSign=false, where still |y| < pw u < |hi|!
                have hno_u : pw u ≤ Rat.abs hi.toRat := by
                  rw [abs_toRat_eq hhif]
                  have h1 : (1 : Rat) ≤ (hi.mant : Rat) := by exact_mod_cast mant_pos_of_not_zero hhinz
                  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos hi.lsbExp))
                  rw [Rat.one_mul] at h2
                  have h3 := pw_le (ulpDir_le_lsbExp hi sameSign)
                  grind
                have : Rat.abs hi.toRat = Rat.abs y.toRat := by
                  rw [show hi.toRat = -y.toRat by grind, abs_neg]
                grind
              have hx_eq : x = ofRat (hi.toRat + y.toRat) := by
                dsimp only [x]; rw [add_of_finite hhif hyf, ite_eq_right hx_ne]
              have hno := no_float_between hhif hhinz hxf sameSign
              have habs_sd := abs_stepDir hi sameSign
              have hx_dich : x.toRat = hi.toRat ∨ x.toRat = hi.toRat + stepDir hi sameSign := by
                rcases hdir with ⟨hsd_pos, hlo_pos⟩ | ⟨hsd_neg, hlo_neg⟩
                · have hsd : stepDir hi sameSign = pw u := by
                    rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
                  have hy_pos : 0 < y.toRat := by rw [hyv]; grind
                  have hy_lt' : y.toRat < pw u := by rw [abs_of_nonneg (Rat.le_of_lt hy_pos)] at hy_lt_u; exact hy_lt_u
                  have hx_ge : hi.toRat ≤ x.toRat := by
                    have hhf' : (ofRat hi.toRat).isFinite = true := by rw [ofRat_toRat hhif hhinz]; exact hhif
                    have hxf' : (ofRat (hi.toRat + y.toRat)).isFinite = true := by rw [← hx_eq]; exact hxf
                    have := ofRat_mono (by grind : hi.toRat ≤ hi.toRat + y.toRat) hhf' hxf'
                    rw [ofRat_toRat hhif hhinz, ← hx_eq] at this
                    exact this
                  have hx_le : x.toRat ≤ hi.toRat + stepDir hi sameSign := by
                    by_cases hcr : hi.mant = 2 ^ 53 - 1 ∧ hi.lsbExp = 971 ∧ sameSign = true
                    · have hmax_hi := hcr
                      -- x finite => x.toRat ≤ hi.toRat
                      have := abs_toRat_lt hxf; have := hcr.1; have := hcr.2.1
                      have hu971 : u = 971 := by dsimp only [u, ulpDir]; simp [hcr.2.2, hcr.2.1]
                      have hhi_max : Rat.abs hi.toRat = ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
                        rw [abs_toRat_eq hhif, hcr.1, hcr.2.1]
                      have hx_max : Rat.abs x.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
                        rw [abs_toRat_eq hxf]
                        have hm : (x.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) :=
                          Rat.natCast_le_natCast.2 (by have := mant_lt x; omega)
                        have h1 := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt (pw_pos x.lsbExp))
                        have h2 := Rat.mul_le_mul_of_nonneg_left (pw_le (lsbExp_le x hxf)) (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
                        grind
                      rw [abs_le_iff_rat] at hx_max
                      have hhi_pos : 0 ≤ hi.toRat := by
                        have hss : (hi.toRat < 0) = (lo.toRat < 0) := of_decide_eq_true hcr.2.2
                        have : ¬ hi.toRat < 0 := by rw [hss]; grind
                        exact Rat.not_lt.1 this
                      rw [abs_of_nonneg hhi_pos] at hhi_max
                      have := pw_pos u; grind
                    · have hadj : Rep binary64 (hi.toRat + stepDir hi sameSign) ∧
                          Rat.abs (hi.toRat + stepDir hi sameSign) < overflowLimit := by
                        cases hs : sameSign
                        · exact adj_toward_rep hhif hhinz
                        · exact adj_away_rep hhif (fun ⟨a, b⟩ => hcr ⟨a, b, hs⟩)
                      rw [hx_eq]
                      have := ofRat_mono (by grind : hi.toRat + y.toRat ≤ hi.toRat + stepDir hi sameSign)
                        (by rwa [← hx_eq]) ((ofRat_isFinite _).2 hadj.2)
                      rwa [ofRat_exact hadj.1 hadj.2] at this
                  by_cases h1 : x.toRat = hi.toRat
                  · left; exact h1
                  · by_cases h2 : x.toRat = hi.toRat + stepDir hi sameSign
                    · right; exact h2
                    · exact absurd (Or.inl ⟨by grind, by grind⟩) hno
                · have hsd : stepDir hi sameSign = -pw u := by
                    have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
                  have hy_neg : y.toRat < 0 := by rw [hyv]; grind
                  have hy_gt' : -pw u < y.toRat := by rw [abs_of_nonpos (Rat.le_of_lt hy_neg)] at hy_lt_u; grind
                  have hx_le : x.toRat ≤ hi.toRat := by
                    have hhf' : (ofRat hi.toRat).isFinite = true := by rw [ofRat_toRat hhif hhinz]; exact hhif
                    have hxf' : (ofRat (hi.toRat + y.toRat)).isFinite = true := by rw [← hx_eq]; exact hxf
                    have := ofRat_mono (by grind : hi.toRat + y.toRat ≤ hi.toRat) hxf' hhf'
                    rw [ofRat_toRat hhif hhinz, ← hx_eq] at this
                    exact this
                  have hx_ge : hi.toRat + stepDir hi sameSign ≤ x.toRat := by
                    by_cases hcr : hi.mant = 2 ^ 53 - 1 ∧ hi.lsbExp = 971 ∧ sameSign = true
                    · have hu971 : u = 971 := by dsimp only [u, ulpDir]; simp [hcr.2.2, hcr.2.1]
                      have hhi_max : Rat.abs hi.toRat = ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
                        rw [abs_toRat_eq hhif, hcr.1, hcr.2.1]
                      have hx_max : Rat.abs x.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
                        rw [abs_toRat_eq hxf]
                        have hm : (x.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) :=
                          Rat.natCast_le_natCast.2 (by have := mant_lt x; omega)
                        have h1 := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt (pw_pos x.lsbExp))
                        have h2 := Rat.mul_le_mul_of_nonneg_left (pw_le (lsbExp_le x hxf)) (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
                        grind
                      rw [abs_le_iff_rat] at hx_max
                      have hhi_neg : hi.toRat < 0 := by
                        have hss : (hi.toRat < 0) = (lo.toRat < 0) := of_decide_eq_true hcr.2.2
                        rw [hss]; exact hlo_neg
                      rw [abs_of_nonpos (Rat.le_of_lt hhi_neg)] at hhi_max
                      have := pw_pos u; grind
                    · have hadj : Rep binary64 (hi.toRat + stepDir hi sameSign) ∧
                          Rat.abs (hi.toRat + stepDir hi sameSign) < overflowLimit := by
                        cases hs : sameSign
                        · exact adj_toward_rep hhif hhinz
                        · exact adj_away_rep hhif (fun ⟨a, b⟩ => hcr ⟨a, b, hs⟩)
                      rw [hx_eq]
                      have := ofRat_mono (by grind : hi.toRat + stepDir hi sameSign ≤ hi.toRat + y.toRat)
                        ((ofRat_isFinite _).2 hadj.2) (by rwa [← hx_eq])
                      rwa [ofRat_exact hadj.1 hadj.2] at this
                  by_cases h1 : x.toRat = hi.toRat
                  · left; exact h1
                  · by_cases h2 : x.toRat = hi.toRat + stepDir hi sameSign
                    · right; exact h2
                    · exact absurd (Or.inr ⟨by grind, by grind⟩) hno
              rcases hx_dich with hxe | hxe
              · have hyr_ex := sub_exact hxf hhif (by rw [hxe, Rat.sub_self]; exact rep_zero)
                  (by rw [hxe, Rat.sub_self, abs_of_nonneg (by decide)]; exact overflowLimit_pos)
                rw [eq_of_finite hyf hyr_ex.1, hyr_ex.2, hxe, Rat.sub_self]
                have hy_ne : y.toRat ≠ 0 := by rw [hyv]; grind
                exact decide_eq_false hy_ne
              · have hsd_rep : Rep binary64 (stepDir hi sameSign) := stepDir_rep hi sameSign
                have hsd_lim : Rat.abs (stepDir hi sameSign) < overflowLimit := by
                  rw [abs_stepDir]
                  have h1 : pw u ≤ pw 971 := pw_le hu_le
                  have h2 : pw 971 < overflowLimit := by
                    unfold overflowLimit; rw [show pw 971 = 2 * pw 970 from pw_succ 970]
                    have hc : (2 : Rat) < ((2 ^ 54 - 1 : Nat) : Rat) := by exact_mod_cast (by decide : 2 < 2 ^ 54 - 1)
                    exact Rat.mul_lt_mul_of_pos_right hc (pw_pos 970)
                  grind
                have hyr_ex := sub_exact hxf hhif
                  (by rw [hxe, show hi.toRat + stepDir hi sameSign - hi.toRat = stepDir hi sameSign by grind]; exact hsd_rep)
                  (by rw [hxe, show hi.toRat + stepDir hi sameSign - hi.toRat = stepDir hi sameSign by grind]; exact hsd_lim)
                rw [eq_of_finite hyf hyr_ex.1, hyr_ex.2, hxe, show hi.toRat + stepDir hi sameSign - hi.toRat = stepDir hi sameSign by grind]
                have hne : y.toRat ≠ stepDir hi sameSign := by
                  intro heq; rw [heq, abs_stepDir] at hy_lt_u; grind
                exact decide_eq_false hne
          change F64.eq (F64.mul lo c2) (F64.sub (F64.add hi (F64.mul lo c2)) hi) = false at hneq
          simp only [hneq, Bool.false_eq_true, ite_false]
          exact ⟨fun _ => hofRat_hi.symm, fun h0 => absurd h0 hSne⟩
        · simp only [hmatch, decide_false, Bool.false_eq_true, ite_false]
          exact ⟨fun _ => hofRat_hi.symm, fun h0 => absurd h0 hSne⟩
      · -- Exactly at half ULP (`|lo| = 2^(u - 1)`).
        have heq_half : Rat.abs lo.toRat = pw (u - 1) := by have := hbound.1; grind
        have hnot_cr : ¬ (hi.mant = 2 ^ 53 - 1 ∧ hi.lsbExp = 971 ∧ sameSign = true) := by
          intro hc; have := hbound.2.1 hc; grind
        have hadj : Rep binary64 (hi.toRat + stepDir hi sameSign) ∧
            Rat.abs (hi.toRat + stepDir hi sameSign) < overflowLimit := by
          cases hs : sameSign
          · exact adj_toward_rep hhif hhinz
          · exact adj_away_rep hhif (fun ⟨a, b⟩ => hnot_cr ⟨a, b, hs⟩)
        have hne0 : hi.toRat + stepDir hi sameSign ≠ 0 := by
          have hu_ge : -1073 ≤ u := by
            have := abs_toRat_ge_tiny hlof hloz
            have := pw_le_pw_iff.1 (by grind : pw (-1074) ≤ pw (u - 1))
            omega
          have hhi_gt : pw u < Rat.abs hi.toRat := by
            have h1 := ulpDir_le_lsbExp hi sameSign
            have h2 := lsbExp_ge hi
            have hm52 : 2 ^ 52 ≤ hi.mant := by
              rcases mant_canon hi with h | h; exact h
              exfalso; omega
            rw [abs_toRat_eq hhif]
            have h3 : (1 : Rat) < ((2 ^ 52 : Nat) : Rat) := by exact_mod_cast (by decide : 1 < 2 ^ 52)
            have h4 := Rat.mul_lt_mul_of_pos_right h3 (pw_pos hi.lsbExp)
            rw [Rat.one_mul] at h4
            have h5 := Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm52) (Rat.le_of_lt (pw_pos hi.lsbExp))
            have h6 : pw u ≤ pw hi.lsbExp := pw_le h1
            grind
          have habs_sd := abs_stepDir hi sameSign
          intro h0; have : Rat.abs hi.toRat = Rat.abs (stepDir hi sameSign) := by
            have : hi.toRat = -stepDir hi sameSign := by grind
            rw [this, abs_neg]
          grind
        by_cases hmatch : (lo.toRat < 0) = (rem < 0)
        · -- `lo` and `rem` reinforce: past half ULP, returns `ofRat (hi + stepDir)`.
          simp only [hmatch, decide_true, ite_true]
          have hδ_abs : Rat.abs (lo.toRat + rem) = Rat.abs lo.toRat + Rat.abs rem := by
            rw [abs_eq_ite (lo.toRat + rem), abs_eq_ite lo.toRat, abs_eq_ite rem]
            split <;> split <;> split <;> grind
          have hgt : pw (u - 1) < Rat.abs (lo.toRat + rem) := by
            have : 0 < Rat.abs rem := by
              rw [abs_eq_ite]; split <;> grind
            grind
          have hlt : Rat.abs (lo.toRat + rem) < pw u := by grind
          have hofRat_adj : ofRat S = ofRat (hi.toRat + stepDir hi sameSign) := by
            rw [hS_decomp]; exact ofRat_eq_adj_of_gt_half hhif hhinz hdir_δ hgt hlt hadj hne0
          obtain ⟨hyf, hyv⟩ := mul_c2_exact hlof hloz hlo_le_970
          have hy_eq_sd : (F64.mul lo c2).toRat = stepDir hi sameSign := by
            have habs_sd := abs_stepDir hi sameSign
            rcases hdir with ⟨hsd_pos, hlo_pos⟩ | ⟨hsd_neg, hlo_neg⟩
            · have hsd : stepDir hi sameSign = pw u := by
                rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
              rw [abs_of_nonneg (Rat.le_of_lt hlo_pos)] at heq_half
              rw [hyv, heq_half, hsd]; exact h2pw.symm
            · have hsd : stepDir hi sameSign = -pw u := by
                have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
              rw [abs_of_nonpos (Rat.le_of_lt hlo_neg)] at heq_half
              rw [hyv, hsd]; grind
          have hx_eq : F64.add hi (F64.mul lo c2) = ofRat (hi.toRat + stepDir hi sameSign) := by
            rw [add_of_finite hhif hyf, hy_eq_sd, ite_eq_right hne0]
          have hxf : (F64.add hi (F64.mul lo c2)).isFinite = true := by
            rw [hx_eq]; exact (ofRat_isFinite _).2 hadj.2
          have hxv : (F64.add hi (F64.mul lo c2)).toRat = hi.toRat + stepDir hi sameSign := by
            rw [hx_eq]; exact ofRat_exact hadj.1 hadj.2
          have hsd_rep : Rep binary64 (stepDir hi sameSign) := stepDir_rep hi sameSign
          have hsd_lim : Rat.abs (stepDir hi sameSign) < overflowLimit := by
            rw [abs_stepDir]
            have h1 : pw u ≤ pw 971 := pw_le hu_le
            have h2 : pw 971 < overflowLimit := by
              unfold overflowLimit; rw [show pw 971 = 2 * pw 970 from pw_succ 970]
              have hc : (2 : Rat) < ((2 ^ 54 - 1 : Nat) : Rat) := by exact_mod_cast (by decide : 2 < 2 ^ 54 - 1)
              exact Rat.mul_lt_mul_of_pos_right hc (pw_pos 970)
            grind
          have hyr_ex := sub_exact hxf hhif
            (by rw [hxv, show hi.toRat + stepDir hi sameSign - hi.toRat = stepDir hi sameSign by grind]; exact hsd_rep)
            (by rw [hxv, show hi.toRat + stepDir hi sameSign - hi.toRat = stepDir hi sameSign by grind]; exact hsd_lim)
          have heq_b : F64.eq (F64.mul lo c2) (F64.sub (F64.add hi (F64.mul lo c2)) hi) = true := by
            rw [eq_of_finite hyf hyr_ex.1, hy_eq_sd, hyr_ex.2, hxv,
                show hi.toRat + stepDir hi sameSign - hi.toRat = stepDir hi sameSign by grind]
            exact decide_eq_true rfl
          simp only [heq_b, ite_true]
          exact ⟨fun _ => by rw [hx_eq, hofRat_adj], fun h0 => absurd h0 hSne⟩
        · -- `lo` and `rem` oppose: strictly below half ULP, returns `hi`.
          simp only [hmatch, decide_false, Bool.false_eq_true, ite_false]
          have hδ_lt : Rat.abs (lo.toRat + rem) < pw (u - 1) := by
            by_cases hlo0 : lo.toRat < 0
            · have hrem_nn : ¬ rem < 0 := by intro h; exact hmatch (by simp [hlo0, h])
              have hrem_pos : 0 < rem := by grind
              rw [abs_of_nonpos (Rat.le_of_lt hlo0)] at heq_half hrem_lt_lo
              rw [abs_of_nonneg (Rat.le_of_lt hrem_pos)] at hrem_lt_lo
              rw [abs_of_nonpos (by grind : lo.toRat + rem ≤ 0)]; grind
            · have hrem_neg : rem < 0 := by
                apply Classical.byContradiction; intro h; exact hmatch (by simp [hlo0, h])
              rw [abs_of_nonneg (Rat.not_lt.1 hlo0)] at heq_half hrem_lt_lo
              rw [abs_of_nonpos (Rat.le_of_lt hrem_neg)] at hrem_lt_lo
              rw [abs_of_nonneg (by grind : 0 ≤ lo.toRat + rem)]; grind
          refine ⟨fun _ => ?_, fun h0 => absurd h0 hSne⟩
          rw [hS_decomp]; exact (ofRat_eq_of_lt_half hhif hhinz hdir_δ hδ_lt hSlim').symm

/-! ## Main theorem -/

theorem fsumCorrectlyRounded_proven : FsumCorrectlyRounded := by
  intro xs hfin
  rw [math_fsum_eq]
  have hinv0 : FsumInv {} 0 := ⟨trivial, by simp, rfl, by decide, by decide, by decide⟩
  rcases fold_fsum_inv xs {} 0 hfin hinv0 with herr | ⟨st, hok, hinv⟩
  · simp only [bind, Except.bind, herr]
  · simp only [bind, Except.bind, hok, It.finish, Rat.zero_add] at hinv ⊢
    have hc := fsumEnd_correct hinv
    cases hf : fsumEnd st with
    | ok r => rw [hf] at hc; exact hc
    | error e => rw [hf] at hc; exact hc.elim

end PyLean.MathInt
