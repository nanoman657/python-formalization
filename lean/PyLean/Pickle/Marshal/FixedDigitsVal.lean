import PyLean.Binary64.Dtoa

/-!
# Decimal digit strings as values (for the `fixedDigits` accuracy lemma)

`dtoa` keeps its digits reversed: the head is the least significant. `dval` is the integer the
ASCII digits spell; `val10 s k` is the value of the digit string `s` whose leading digit has
weight `10^k`, i.e. `dval s * 10^(k + 1 - len s)`. `bumpUp` and `stripTrailingZeros`
(dtoa.c:2520-2528, :2775-2787) are shown to add one unit in the last place and to keep the
value, respectively.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64

/-- `10^n` as a `Rat`, by recursion (no `Pow` instance needed). -/
def pw10 : Nat → Rat
  | 0 => 1
  | n + 1 => 10 * pw10 n

/-- `10^e` for an integer exponent. -/
def p10 : Int → Rat
  | .ofNat n => pw10 n
  | .negSucc n => (pw10 (n + 1))⁻¹

theorem pw10_pos (n : Nat) : 0 < pw10 n := by
  induction n with
  | zero => show (0:Rat) < 1; decide
  | succ n ih => show 0 < 10 * pw10 n; grind

theorem pw10_ne (n : Nat) : pw10 n ≠ 0 := by
  have := pw10_pos n; grind

theorem p10_pos (e : Int) : 0 < p10 e := by
  cases e with
  | ofNat n => exact pw10_pos n
  | negSucc n =>
    show 0 < (pw10 (n + 1))⁻¹
    exact Rat.inv_pos.2 (pw10_pos _)

theorem p10_succ (e : Int) : p10 (e + 1) = 10 * p10 e := by
  cases e with
  | ofNat n =>
    show pw10 (n + 1) = 10 * pw10 n
    rfl
  | negSucc n =>
    cases n with
    | zero =>
      show pw10 0 = 10 * (pw10 1)⁻¹
      have : pw10 1 = 10 := by show 10 * (1 : Rat) = 10; grind
      rw [this]; show (1 : Rat) = 10 * (10 : Rat)⁻¹; grind
    | succ m =>
      have h : Int.negSucc (m + 1) + 1 = Int.negSucc m := by omega
      rw [h]
      show (pw10 (m + 1))⁻¹ = 10 * (pw10 (m + 1 + 1))⁻¹
      have h1 : pw10 (m + 1 + 1) = 10 * pw10 (m + 1) := rfl
      rw [h1]
      have := pw10_ne (m + 1)
      grind

/-- The integer the (reversed, ASCII) digits spell. -/
def dval : List Nat → Nat
  | [] => 0
  | d :: s => (d - 48) + 10 * dval s

/-- Value of the digit string `s` whose leading digit has weight `10^k`. -/
def val10 (s : List Nat) (k : Int) : Rat :=
  (dval s : Rat) * p10 (k + 1 - (s.length : Int))

/-- All entries are ASCII decimal digits. -/
def DigitsOK (s : List Nat) : Prop := ∀ d ∈ s, 48 ≤ d ∧ d ≤ 57

theorem strip_val (s : List Nat) (k : Int) :
    val10 (stripTrailingZeros s) k = val10 s k := by
  induction s with
  | nil => rfl
  | cons d t ih =>
    by_cases hd : d = 48
    · subst hd
      have e : stripTrailingZeros (48 :: t) = stripTrailingZeros t := by
        simp [stripTrailingZeros, List.dropWhile]
      rw [e, ih]
      unfold val10
      have : dval (48 :: t) = 10 * dval t := by simp [dval]
      rw [this]
      have hl : ((48 :: t).length : Int) = (t.length : Int) + 1 := by simp
      rw [hl]
      have h2 : k + 1 - ((t.length : Int) + 1) + 1 = k + 1 - (t.length : Int) := by omega
      have h3 := p10_succ (k + 1 - ((t.length : Int) + 1))
      rw [h2] at h3
      rw [h3]
      have : ((10 * dval t : Nat) : Rat) = 10 * (dval t : Rat) := by
        exact_mod_cast rfl
      rw [this]
      grind
    · have hb : (d == 48) = false := by simp [hd]
      have e : stripTrailingZeros (d :: t) = d :: t := by
        simp [stripTrailingZeros, List.dropWhile, hb]
      rw [e]

theorem bump_val (s : List Nat) (k : Int) (hs : DigitsOK s) (hne : s ≠ []) :
    DigitsOK (bumpUp s k).1 ∧ (bumpUp s k).1 ≠ [] ∧
      val10 (bumpUp s k).1 (bumpUp s k).2 = val10 s k + p10 (k + 1 - (s.length : Int)) := by
  induction s with
  | nil => exact absurd rfl hne
  | cons d ds ih =>
    have hd := hs d (List.mem_cons_self ..)
    by_cases h57 : d = 57
    · subst h57
      cases ds with
      | nil =>
        have e : bumpUp [57] k = ([49], k + 1) := by simp [bumpUp]
        rw [e]
        refine ⟨?_, by simp, ?_⟩
        · intro x hx; simp at hx; subst hx; omega
        · unfold val10
          simp only [dval, List.length_cons, List.length_nil]
          have h1 : (k + 1 + 1 - ((0 + 1 : Nat) : Int)) = k + 1 := by omega
          have h2 : (k + 1 - ((0 + 1 : Nat) : Int)) = k := by omega
          have h3 : (k + 1 - ((0 + 1 : Nat) : Int)) + 1 = k + 1 := by omega
          rw [h1, h2]
          have := p10_succ k
          have : ((49 - 48 + 10 * 0 : Nat) : Rat) = 1 := by exact_mod_cast rfl
          have h9 : ((57 - 48 + 10 * 0 : Nat) : Rat) = 9 := by exact_mod_cast rfl
          rw [‹((49 - 48 + 10 * 0 : Nat) : Rat) = 1›, h9]
          grind
      | cons e es =>
        have e1 : bumpUp (57 :: e :: es) k = bumpUp (e :: es) k := by simp [bumpUp]
        have hs' : DigitsOK (e :: es) := fun x hx => hs x (List.mem_cons_of_mem _ hx)
        obtain ⟨h1, h2, h3⟩ := ih hs' (by simp)
        rw [e1]
        refine ⟨h1, h2, ?_⟩
        rw [h3]
        unfold val10
        have hl : ((57 :: e :: es).length : Int) = ((e :: es).length : Int) + 1 := by simp
        rw [hl]
        generalize ((e :: es).length : Int) = n
        have h4 : k + 1 - (n + 1) + 1 = k + 1 - n := by omega
        have h5 := p10_succ (k + 1 - (n + 1))
        rw [h4] at h5
        have hdv : dval (57 :: e :: es) = 9 + 10 * dval (e :: es) := by simp [dval]
        rw [hdv]
        have : ((9 + 10 * dval (e :: es) : Nat) : Rat) = 9 + 10 * (dval (e :: es) : Rat) := by
          exact_mod_cast rfl
        rw [this, h5]
        grind
    · have e1 : bumpUp (d :: ds) k = ((d + 1) :: ds, k) := by simp [bumpUp, h57]
      rw [e1]
      refine ⟨?_, by simp, ?_⟩
      · intro x hx
        simp at hx
        rcases hx with hx | hx
        · subst hx; omega
        · exact hs x (List.mem_cons_of_mem _ hx)
      · unfold val10
        simp only [dval, List.length_cons]
        have : ((d + 1 - 48 + 10 * dval ds : Nat) : Rat) = ((d - 48 + 10 * dval ds : Nat) : Rat) + 1 := by
          have : d + 1 - 48 + 10 * dval ds = (d - 48 + 10 * dval ds) + 1 := by omega
          rw [this]; exact_mod_cast rfl
        rw [this]
        grind

end PyLean.Pickle.Marshal
