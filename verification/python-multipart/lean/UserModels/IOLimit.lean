import UserModels.Basic

/-!
The `max_size` check in the parsers' constructors and the size accounting in
their `write` methods (`python_multipart/multipart.py`: `OctetStreamParser`
`752-786`, `QuerystringParser` `837-877`, `MultipartParser` `1090-1150`).

`max_size` is any real `Number`: infinities, NaN, or the exact rational
`num / (den + 1)`, which covers ints, finite floats and fractions. For a float
`int(max_size - current)` is computed in float arithmetic; it is exact below
`2^53`, and the model is exact everywhere. Complex and `Decimal` are out of scope.

One write is its length and whether a callback raises while the parser handles
it (the caller catches that and keeps writing). Each `write` returns the number
of bytes it hands on to be parsed and the new `_current_size`.
`fixed := false` mirrors the original code, `true` the patch.
-/

namespace UserModels.IOLimit

open UserModels

inductive Num where
  | nan | inf | negInf
  | fin (num : Int) (den : Nat)        -- `num / (den + 1)`
  deriving DecidableEq, Repr

/-- `max_size < 1`. -/
def lt1 : Num → Bool
  | .nan => false
  | .inf => false
  | .negInf => true
  | .fin n d => decide (n < (d : Int) + 1)

/-- `max_size >= 1`. -/
def ge1 : Num → Bool
  | .nan => false
  | .inf => true
  | .negInf => false
  | .fin n d => decide ((d : Int) + 1 ≤ n)

/-- Whether the constructor accepts: original `not max_size < 1`, patched
`max_size >= 1`. -/
def accepts (fixed : Bool) (m : Num) : Bool := if fixed then ge1 m else !lt1 m

/-- `x > max_size`. -/
def gt (x : Nat) : Num → Bool
  | .nan => false
  | .inf => false
  | .negInf => true
  | .fin n d => decide (n < (x : Int) * ((d : Int) + 1))

/-- `x <= max_size`. -/
def le (x : Nat) : Num → Bool
  | .nan => false
  | .inf => true
  | .negInf => false
  | .fin n d => decide ((x : Int) * ((d : Int) + 1) ≤ n)

/-- `int(max_size - self._current_size)`, when that difference is not negative. -/
def room (size : Nat) : Num → Nat
  | .fin n d => ((n - (size : Int) * ((d : Int) + 1)) / ((d : Int) + 1)).toNat
  | _ => 0

def dataLen (m : Num) (size len : Nat) : Nat := if gt (size + len) m then room size m else len

/-- `OctetStreamParser.write` adds to `_current_size` before the callback. -/
def writeOctet (_fixed : Bool) (m : Num) (size : Nat) (w : Nat × Bool) : Nat × Nat :=
  let n := dataLen m size w.1
  (n, size + n)

/-- `QuerystringParser.write`. Original: `l = 0; try: l = _internal_write(...)`
`finally: _current_size += l`, so a raising callback counts nothing. -/
def writeQuerystring (fixed : Bool) (m : Num) (size : Nat) (w : Nat × Bool) : Nat × Nat :=
  let n := dataLen m size w.1
  if fixed then (n, size + n)
  else (n, size + if w.2 then 0 else n)

/-- `MultipartParser.write`, the same accounting. -/
def writeMultipart (fixed : Bool) (m : Num) (size : Nat) (w : Nat × Bool) : Nat × Nat :=
  let n := dataLen m size w.1
  if fixed then (n, size + n)
  else (n, size + if w.2 then 0 else n)

/-- The number of bytes handed on by a sequence of writes. -/
def handed (write : Nat → Nat × Bool → Nat × Nat) : Nat → List (Nat × Bool) → Nat
  | _, [] => 0
  | size, w :: ws => (write size w).1 + handed write (write size w).2 ws

def total (ws : List (Nat × Bool)) : Nat := (ws.map Prod.fst).sum

/-- Exactly the first `max_size` bytes are handed on: never more than
`max_size`, and either everything or as many as fit. -/
def Exactly (m : Num) (h all : Nat) : Prop := le h m = true ∧ (h = all ∨ le (h + 1) m = false)

def OctetOriginal : Prop :=
  ∀ (m : Num) (ws : List (Nat × Bool)), accepts false m = true →
    Exactly m (handed (writeOctet false m) 0 ws) (total ws)
def OctetFixed : Prop :=
  ∀ (m : Num) (ws : List (Nat × Bool)), accepts true m = true →
    Exactly m (handed (writeOctet true m) 0 ws) (total ws)
def QuerystringOriginal : Prop :=
  ∀ (m : Num) (ws : List (Nat × Bool)), accepts false m = true →
    Exactly m (handed (writeQuerystring false m) 0 ws) (total ws)
def QuerystringFixed : Prop :=
  ∀ (m : Num) (ws : List (Nat × Bool)), accepts true m = true →
    Exactly m (handed (writeQuerystring true m) 0 ws) (total ws)
def MultipartOriginal : Prop :=
  ∀ (m : Num) (ws : List (Nat × Bool)), accepts false m = true →
    Exactly m (handed (writeMultipart false m) 0 ws) (total ws)
def MultipartFixed : Prop :=
  ∀ (m : Num) (ws : List (Nat × Bool)), accepts true m = true →
    Exactly m (handed (writeMultipart true m) 0 ws) (total ws)

theorem le_mono (m : Num) (a b : Nat) (hab : a ≤ b) (h : le b m = true) : le a m = true := by
  cases m with
  | nan => simp [le] at h
  | negInf => simp [le] at h
  | inf => rfl
  | fin n d =>
    simp only [le, decide_eq_true_eq] at h ⊢
    have : (a : Int) * ((d : Int) + 1) ≤ (b : Int) * ((d : Int) + 1) :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega

theorem step (m : Num) (size len : Nat) (hm : ge1 m = true) (h : le size m = true) :
    le (size + dataLen m size len) m = true
    ∧ dataLen m size len ≤ len
    ∧ (dataLen m size len = len ∨ le (size + dataLen m size len + 1) m = false) := by
  cases m with
  | nan => simp [ge1] at hm
  | negInf => simp [ge1] at hm
  | inf => simp [dataLen, gt, le]
  | fin n d =>
    simp only [le, decide_eq_true_eq] at h
    unfold dataLen
    split
    · next hg =>
      simp only [gt, decide_eq_true_eq] at hg
      simp only [le, room, decide_eq_true_eq, decide_eq_false_iff_not]
      have hp : (0 : Int) < (d : Int) + 1 := by omega
      have h0 : 0 ≤ (n - (size : Int) * ((d : Int) + 1)) / ((d : Int) + 1) :=
        Int.ediv_nonneg (by omega) (Int.le_of_lt hp)
      have h1 := Int.ediv_mul_le (n - (size : Int) * ((d : Int) + 1)) (Int.ne_of_gt hp)
      have h2 := Int.lt_ediv_add_one_mul_self (n - (size : Int) * ((d : Int) + 1)) hp
      obtain ⟨q, hq⟩ : ∃ q, (n - (size : Int) * ((d : Int) + 1)) / ((d : Int) + 1) = q := ⟨_, rfl⟩
      simp only [hq] at h0 h1 h2 ⊢
      have hcast : ((size + q.toNat : Nat) : Int) = (size : Int) + q := by
        rw [Int.natCast_add, Int.toNat_of_nonneg h0]
      have hcast1 : ((size + q.toNat + 1 : Nat) : Int) = (size : Int) + (q + 1) := by
        rw [Int.natCast_add, hcast]; omega
      refine ⟨?_, ?_, Or.inr ?_⟩
      · rw [hcast, Int.add_mul]; exact decide_eq_true (by omega)
      · have : q < (len : Int) := by
          rcases Int.lt_or_le q (len : Int) with h | h
          · exact h
          · have := Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt hp)
            rw [Int.natCast_add, Int.add_mul] at hg
            omega
        omega
      · rw [hcast1, Int.add_mul]; exact decide_eq_false (by omega)
    · next hg =>
      simp only [gt, decide_eq_true_eq] at hg
      refine ⟨?_, Nat.le_refl _, Or.inl rfl⟩
      simp only [le, decide_eq_true_eq]; omega

/-- Any `write` that counts every byte it hands on enforces the limit exactly. -/
theorem exact_of_counts (m : Num) (hm : ge1 m = true) (write : Nat → Nat × Bool → Nat × Nat)
    (hw : ∀ size w, write size w = (dataLen m size w.1, size + dataLen m size w.1)) :
    ∀ (ws : List (Nat × Bool)) (size : Nat), le size m = true →
      le (size + handed write size ws) m = true
      ∧ handed write size ws ≤ total ws
      ∧ (handed write size ws = total ws ∨ le (size + handed write size ws + 1) m = false) := by
  intro ws
  induction ws with
  | nil => intro size h; exact ⟨by simpa [handed], by simp [handed, total], Or.inl rfl⟩
  | cons w ws ih =>
    intro size hs
    obtain ⟨h1, h2, h3⟩ := step m size w.1 hm hs
    obtain ⟨i1, i2, i3⟩ := ih _ h1
    have hh : handed write size (w :: ws)
        = dataLen m size w.1 + handed write (size + dataLen m size w.1) ws := by
      simp [handed, hw]
    have ht : total (w :: ws) = w.1 + total ws := by simp [total]
    rw [hh, ht]
    refine ⟨by rwa [← Nat.add_assoc], by omega, ?_⟩
    rcases h3 with h3 | h3
    · rcases i3 with i3 | i3
      · exact Or.inl (by omega)
      · exact Or.inr (by rwa [← Nat.add_assoc])
    · have h0 : handed write (size + dataLen m size w.1) ws = 0 := by
        rcases Nat.eq_zero_or_pos (handed write (size + dataLen m size w.1) ws) with h | h
        · exact h
        · rw [le_mono m (size + dataLen m size w.1 + 1) _ (by omega) i1] at h3
          cases h3
      exact Or.inr (by rw [h0]; simpa using h3)

theorem exactly_of_counts (m : Num) (hm : accepts true m = true) (write : Nat → Nat × Bool → Nat × Nat)
    (hw : ∀ size w, write size w = (dataLen m size w.1, size + dataLen m size w.1))
    (ws : List (Nat × Bool)) : Exactly m (handed write 0 ws) (total ws) := by
  simp only [accepts, if_true] at hm
  have h0 : le 0 m = true := by
    cases m with
    | nan => simp [ge1] at hm
    | negInf => simp [ge1] at hm
    | inf => rfl
    | fin n d =>
      simp only [ge1, decide_eq_true_eq] at hm
      simp only [le, decide_eq_true_eq, Int.natCast_zero, Int.zero_mul]
      omega
  have := exact_of_counts m hm write hw ws 0 h0
  simp only [Nat.zero_add] at this
  exact ⟨this.1, this.2.2⟩

theorem octetFixed_proven : OctetFixed :=
  fun m ws h => exactly_of_counts m h _ (fun _ _ => rfl) ws
theorem querystringFixed_proven : QuerystringFixed :=
  fun m ws h => exactly_of_counts m h _ (fun _ _ => rfl) ws
theorem multipartFixed_proven : MultipartFixed :=
  fun m ws h => exactly_of_counts m h _ (fun _ _ => rfl) ws

/-- `float("nan")` passes `max_size < 1` and then limits nothing. -/
theorem octetOriginal_refuted : ¬ OctetOriginal := by
  intro h
  exact absurd (h .nan [(1, false)] (by decide)).1 (by decide)

/-- A callback that raises on the first of two writes of 4 bytes, `max_size=4`. -/
theorem querystringOriginal_refuted : ¬ QuerystringOriginal := by
  intro h
  exact absurd (h (.fin 4 0) [(4, true), (4, false)] (by decide)).1 (by decide)

theorem multipartOriginal_refuted : ¬ MultipartOriginal := by
  intro h
  exact absurd (h (.fin 4 0) [(4, true), (4, false)] (by decide)).1 (by decide)

end UserModels.IOLimit
