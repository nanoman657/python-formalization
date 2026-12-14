import PyLean.Pickle.Marshal.Write

/-!
# `marshal` ints: the writer's two long paths, and `dumpsCore` then `loads`

`w_PyLong` (Python/marshal.c:301-380) writes an int that does not fit 32 bits as `TYPE_LONG`: a
signed count of base-`2 ^ 15` digits, then the digits. It has two paths, one from the C `long`
value (`!long_export.digits`, :315-331) and one from the base-`2 ^ 30` digit array (:333-374);
`r_PyLong` (:1063-1113) reads them back. The lemmas below run the model on symbolic input:
`Writes m b` says `m` appends exactly `b`, `Reads m b a` that `m` consumes exactly `b` and
returns `a`.
-/


namespace PyLean.Pickle.Marshal
open PyLean

def Writes (m : WM Unit) (b : List Nat) : Prop :=
  ∀ s : WSt, m.run s = .ok ((), { s with out := s.out ++ b })

theorem Writes.seq {m₁ m₂ : WM Unit} {b₁ b₂ : List Nat} (h₁ : Writes m₁ b₁) (h₂ : Writes m₂ b₂) :
    Writes (do m₁; m₂) (b₁ ++ b₂) := by
  intro s
  rw [StateT.run_bind, h₁ s]
  show (m₂.run _) = _
  rw [h₂]
  simp [List.append_assoc]

theorem Writes.pure : Writes (pure () : WM Unit) [] := by intro s; simp; rfl

theorem Writes.congr {m : WM Unit} {b b' : List Nat} (h : Writes m b) (e : b = b') : Writes m b' :=
  e ▸ h

theorem wByte_writes (c : Nat) : Writes (wByte c) [c % 256] := by
  intro s; rfl

def shortLE (x : Nat) : List Nat := [x % 256, x / 256 % 256]

theorem wShort_writes (x : Nat) : Writes (wShort (x : Int)) (shortLE x) :=
  ((wByte_writes _).seq (wByte_writes _)).congr (by simp [shortLE]; omega)

def longLE (x : Int) : List Nat :=
  [(x % 256).toNat, (x / 2 ^ 8 % 256).toNat, (x / 2 ^ 16 % 256).toNat, (x / 2 ^ 24 % 256).toNat]

theorem wLong_writes (x : Int) : Writes (wLong x) (longLE x) :=
  ((wByte_writes _).seq ((wByte_writes _).seq ((wByte_writes _).seq (wByte_writes _)))).congr
    (by simp [longLE]; omega)

/-- `do { ... } while (d)` digits of `d`: one short even for 0. -/
def dw (d : Nat) : List Nat := if d < 2 ^ 15 then [d] else d % 2 ^ 15 :: dw (d / 2 ^ 15)
termination_by d
decreasing_by omega

theorem wShortsWhile_writes (d : Nat) : Writes (wShortsWhile d) ((dw d).flatMap shortLE) := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    rw [wShortsWhile, dw]
    have h0 : ((d : Int) % 2 ^ 15) = ((d % 2 ^ 15 : Nat) : Int) := by omega
    by_cases hd : d < 2 ^ 15
    · have : d / 2 ^ 15 = 0 := by omega
      simp only [hd, this, ite_true, ne_eq, not_true_eq_false, ite_false, List.flatMap_cons,
        List.flatMap_nil, List.append_nil]
      rw [h0]
      exact ((wShort_writes _).seq Writes.pure).congr (by simp [shortLE]; omega)
    · have hq : d / 2 ^ 15 ≠ 0 := by omega
      simp only [hd, hq, ite_false, ne_eq, not_false_eq_true, ite_true, List.flatMap_cons]
      rw [h0]
      exact (wShort_writes _).seq (ih _ (by omega))

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem shortCount_eq (d : Nat) : shortCount d = (dw d).length := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    rw [shortCount, dw]
    by_cases hd : d < 2 ^ 15
    · simp [hd]
    · simp only [hd, ite_false, List.length_cons]
      rw [ih _ (by omega)]

/-- The base-`2 ^ 15` digits of `m`, least significant first; none for 0. -/
def b15 (m : Nat) : List Nat := if m = 0 then [] else m % 2 ^ 15 :: b15 (m / 2 ^ 15)
termination_by m
decreasing_by omega

theorem dw_eq_b15 (d : Nat) (h : 0 < d) : dw d = b15 d := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    rw [dw, b15]
    by_cases hd : d < 2 ^ 15
    · have : d / 2 ^ 15 = 0 := by omega
      simp only [hd, ite_true, show d ≠ 0 by omega, ite_false]
      rw [b15]; simp [this]; omega
    · simp only [hd, ite_false, show d ≠ 0 by omega]
      rw [ih _ (by omega) (by omega)]

theorem wLowDigits_writes (ds : List Nat) :
    Writes (wLowDigits ds) (ds.flatMap fun d => shortLE (d % 2 ^ 15) ++ shortLE (d / 2 ^ 15 % 2 ^ 15)) := by
  induction ds with
  | nil => exact Writes.pure
  | cons d ds ih =>
    rw [wLowDigits]
    have e1 : ((d : Int) % 2 ^ 15) = ((d % 2 ^ 15 : Nat) : Int) := by omega
    have e2 : ((d : Int) / 2 ^ 15 % 2 ^ 15) = ((d / 2 ^ 15 % 2 ^ 15 : Nat) : Int) := by omega
    rw [e1, e2]
    exact ((wShort_writes _).seq ((wShort_writes _).seq ih)).congr (by simp)

def low30 (m : Nat) : List Nat := if m < 2 ^ 30 then [] else m % 2 ^ 30 :: low30 (m / 2 ^ 30)
termination_by m
decreasing_by omega

def top30 (m : Nat) : Nat := if m < 2 ^ 30 then m else top30 (m / 2 ^ 30)
termination_by m
decreasing_by omega

theorem digits30_split (m : Nat) :
    digits30 m ≠ [] ∧ (digits30 m).dropLast = low30 m ∧ (digits30 m).getLastD 0 = top30 m ∧
      (digits30 m).length = (low30 m).length + 1 := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    rw [digits30, low30, top30]
    by_cases hm : m < 2 ^ 30
    · simp [hm]
    · simp only [hm, ite_false]
      obtain ⟨h1, h2, h3, h4⟩ := ih (m / 2 ^ 30) (by omega)
      refine ⟨by simp, ?_, ?_, ?_⟩
      · rw [List.dropLast_cons_of_ne_nil h1, h2]
      · rw [List.getLastD_cons, ← h3]
        cases hd : digits30 (m / 2 ^ 30) with
        | nil => exact absurd hd h1
        | cons a l => simp [List.getLast?_cons]
      · simp [h4]

theorem b15_ge (m : Nat) (h : 2 ^ 30 ≤ m) :
    b15 m = m % 2 ^ 15 :: m / 2 ^ 15 % 2 ^ 15 :: b15 (m / 2 ^ 30) := by
  rw [b15, if_neg (by omega), b15, if_neg (by omega)]
  have : m / 2 ^ 15 / 2 ^ 15 = m / 2 ^ 30 := by omega
  rw [this]

/-- The shorts of the 30-bit digits are the base-`2 ^ 15` digits, and `l` counts them. -/
theorem low30_shorts (m : Nat) (h : 0 < m) :
    ((low30 m).flatMap fun d => [d % 2 ^ 15, d / 2 ^ 15 % 2 ^ 15]) ++ dw (top30 m) = b15 m ∧
    (low30 m).length * 2 + shortCount (top30 m) = (b15 m).length := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    rw [low30, top30]
    by_cases hm : m < 2 ^ 30
    · simp only [hm, ite_true, List.flatMap_nil, List.nil_append, List.length_nil, Nat.zero_mul,
        Nat.zero_add]
      rw [shortCount_eq, dw_eq_b15 _ h]
      exact ⟨rfl, rfl⟩
    · simp only [hm, ite_false]
      obtain ⟨ih1, ih2⟩ := ih (m / 2 ^ 30) (by omega) (by omega)
      rw [b15_ge m (by omega)]
      refine ⟨?_, ?_⟩
      · simp only [List.flatMap_cons, List.cons_append, List.nil_append, List.append_assoc]
        rw [ih1]
        have e1 : m % 2 ^ 30 % 2 ^ 15 = m % 2 ^ 15 := by omega
        have e2 : m % 2 ^ 30 / 2 ^ 15 % 2 ^ 15 = m / 2 ^ 15 % 2 ^ 15 := by omega
        rw [e1, e2]
      · simp only [List.length_cons]
        omega

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

/-- The `TYPE_LONG` payload of a nonzero `x`: the signed count, then the shorts. -/
def longPayload (x : Int) : List Nat :=
  longLE (if x < 0 then -((b15 x.natAbs).length : Int) else (b15 x.natAbs).length) ++
    (b15 x.natAbs).flatMap shortLE

theorem wPyLongValue_writes (x : Int) (hx : x ≠ 0) : Writes (wPyLongValue x) (longPayload x) := by
  unfold wPyLongValue longPayload
  have hpos : 0 < x.natAbs := by omega
  dsimp only
  rw [shortCount_eq, dw_eq_b15 _ hpos]
  have h := wShortsWhile_writes x.natAbs
  rw [dw_eq_b15 _ hpos] at h
  exact (wLong_writes _).seq h

theorem wErr_unless {c : Prop} [Decidable c] (hc : ¬c) (e : WErr) :
    Writes (if c then wErr e else pure ()) [] := by
  simp only [hc, ite_false]; exact Writes.pure

theorem wPyLongDigits_writes (x : Int) (hx : x ≠ 0) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    Writes (wPyLongDigits x) (longPayload x) := by
  have hpos : 0 < x.natAbs := by omega
  obtain ⟨_, h2, h3, h4⟩ := digits30_split x.natAbs
  obtain ⟨s1, s2⟩ := low30_shorts x.natAbs hpos
  unfold wPyLongDigits rDigits32 longPayload
  simp only [h2, h3, h4, Nat.add_sub_cancel]
  have hl' : (low30 x.natAbs).length * marshalRatio + shortCount (top30 x.natAbs) = (b15 x.natAbs).length := by
    simp only [marshalRatio]; omega
  rw [hl']
  have hsh := (wLowDigits_writes (low30 x.natAbs)).seq (wShortsWhile_writes (top30 x.natAbs))
  have e : (low30 x.natAbs).flatMap (fun d => shortLE (d % 2 ^ 15) ++ shortLE (d / 2 ^ 15 % 2 ^ 15)) ++
      (dw (top30 x.natAbs)).flatMap shortLE = (b15 x.natAbs).flatMap shortLE := by
    rw [← s1, List.flatMap_append, List.flatMap_assoc]
    simp
  rw [e] at hsh
  rw [if_neg (by omega)]
  simp only [decide_eq_true_eq]
  exact (wLong_writes _).seq hsh

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

/-- `m` reads exactly `b` at the read position and returns `a`. -/
def Reads {α : Type} (m : RM α) (b : List Nat) (a : α) : Prop :=
  ∀ (s : RSt) (rest : List Nat), s.data.drop s.pos = b ++ rest →
    m.run s = .ok (a, { s with pos := s.pos + b.length })

theorem drop_after {s : RSt} {b rest : List Nat} (h : s.data.drop s.pos = b ++ rest) :
    s.data.drop (s.pos + b.length) = rest := by
  rw [← List.drop_drop, h, List.drop_left]

theorem Reads.bind {α β : Type} {m : RM α} {f : α → RM β} {b₁ b₂ : List Nat} {a : α} {c : β}
    (h₁ : Reads m b₁ a) (h₂ : Reads (f a) b₂ c) : Reads (m >>= f) (b₁ ++ b₂) c := by
  intro s rest hs
  rw [List.append_assoc] at hs
  rw [StateT.run_bind, h₁ s _ hs]
  show (f a).run _ = _
  rw [h₂ _ rest (drop_after hs)]
  simp [Nat.add_assoc]

theorem Reads.pure {α : Type} (a : α) : Reads (Pure.pure a : RM α) [] a := by
  intro s rest _; simp; rfl

theorem Reads.congr {α : Type} {m : RM α} {b b' : List Nat} {a : α} (h : Reads m b a) (e : b = b') :
    Reads m b' a := e ▸ h

theorem Reads.map {α β : Type} {m : RM α} {b : List Nat} {a : α} (f : α → β) (h : Reads m b a) :
    Reads (f <$> m) b (f a) := by
  intro s rest hs
  rw [StateT.run_map, h s rest hs]
  rfl

theorem rString_reads (b : List Nat) : Reads (rString b.length) b b := by
  intro s rest hs
  have hlen : b.length ≤ s.data.length - s.pos := by
    have := congrArg List.length hs; simp at this; omega
  have hlt : ¬ (s.data.length - s.pos < b.length) := by omega
  unfold rString
  simp only [StateT.run_bind, StateT.run_get, pure_bind, hlt, ite_false, StateT.run_set,
    StateT.run_pure]
  rw [hs, List.take_left]; rfl

theorem leNat_shortLE (x : Nat) (h : x < 2 ^ 16) : leNat (shortLE x) = x := by
  simp [leNat, shortLE]; omega

theorem rShort_reads (x : Nat) (h : x < 2 ^ 15) : Reads rShort (shortLE x) (x : Int) := by
  unfold rShort
  have := (rString_reads (shortLE x)).bind (f := fun b => Pure.pure (signed 16 (leNat b))) (Reads.pure _)
  simp only [List.append_nil] at this
  rw [leNat_shortLE x (by omega), show signed 16 x = (x : Int) by simp [signed]; omega] at this
  exact this

theorem rLong_reads (x : Int) (h1 : -(2 ^ 31) ≤ x) (h2 : x < 2 ^ 31) : Reads rLong (longLE x) x := by
  unfold rLong
  have := (rString_reads (longLE x)).bind (f := fun b => Pure.pure (signed 32 (leNat b))) (Reads.pure _)
  simp only [List.append_nil] at this
  have e : signed 32 (leNat (longLE x)) = x := by
    simp only [leNat, longLE, signed]
    omega
  rw [e] at this
  exact this

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

/-- `Σ ds[i] * 2 ^ (15 * (j + i))`. -/
def val15 : List Nat → Nat → Nat
  | [], _ => 0
  | a :: as, j => a * 2 ^ (15 * j) + val15 as (j + 1)

theorem digitShorts_reads (top : Bool) (cnt : Nat) (ds : List Nat) (j d : Nat)
    (hlt : ∀ a ∈ ds, a < 2 ^ 15)
    (hnz : ∀ i (hi : i < ds.length), top = true → j + i = cnt - 1 → ds[i] ≠ 0) :
    Reads (digitShorts top cnt ds.length j d) (ds.flatMap shortLE) (d + val15 ds j) := by
  induction ds generalizing j d with
  | nil => simpa [digitShorts, val15] using Reads.pure (α := Nat) d
  | cons a as ih =>
    simp only [List.length_cons, List.flatMap_cons]
    rw [digitShorts]
    have ha := hlt a (by simp)
    refine (rShort_reads a ha).bind ?_
    have h1 : ¬ ((a : Int) < 0 ∨ (a : Int) > marshalBase) := by simp [marshalBase]; omega
    have h2 : ¬ (top = true ∧ (a : Int) = 0 ∧ j = cnt - 1) := by
      rintro ⟨ht, ha0, hj⟩
      exact hnz 0 (by simp) ht (by omega) (by simp; omega)
    simp only [h1, h2, ite_false]
    have := ih (j + 1) (d + a * 2 ^ (15 * j)) (fun b hb => hlt b (by simp [hb]))
      (fun i hi ht hj => by
        have := hnz (i + 1) (by simp; omega) ht (by omega)
        simpa using this)
    simp only [Int.toNat_natCast]
    rw [val15, ← Nat.add_assoc]
    exact this

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

def pairVals : List Nat → List Nat
  | a :: b :: rest => (a + b * 2 ^ 15) :: pairVals rest
  | _ => []

theorem lowDigits_reads (k : Nat) (ds : List Nat) (hlen : ds.length = 2 * k)
    (hlt : ∀ a ∈ ds, a < 2 ^ 15) : Reads (lowDigits k) (ds.flatMap shortLE) (pairVals ds) := by
  induction k generalizing ds with
  | zero =>
    have : ds = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst this
    exact Reads.pure (α := List Nat) []
  | succ k ih =>
    match ds, hlen with
    | a :: b :: rest, hlen =>
      rw [lowDigits]
      have h1 := digitShorts_reads false marshalRatio [a, b] 0 0 (fun x hx => hlt x (by simp at hx ⊢; omega))
        (fun i _ ht => by simp at ht)
      have h2 := ih rest (by simp at hlen; omega) (fun x hx => hlt x (by simp [hx]))
      have e : 0 + val15 [a, b] 0 = a + b * 2 ^ 15 := by simp [val15]
      rw [e] at h1
      have := h1.bind (f := fun d => do let ds ← lowDigits k; return d :: ds)
        (h2.map (fun ds => (a + b * 2 ^ 15) :: ds))
      exact this.congr (by simp)

theorem val15_shift (ys : List Nat) (j : Nat) : val15 ys j = 2 ^ (15 * j) * val15 ys 0 := by
  induction ys generalizing j with
  | nil => simp [val15]
  | cons y ys ih =>
    rw [val15, val15, ih (j + 1), ih 1]
    simp only [Nat.mul_zero, Nat.pow_zero, Nat.mul_one, Nat.zero_add, Nat.mul_add, Nat.mul_add]
    rw [Nat.pow_add, Nat.mul_comm y, Nat.mul_assoc]

theorem val15_append (xs ys : List Nat) :
    val15 (xs ++ ys) 0 = val15 xs 0 + 2 ^ (15 * xs.length) * val15 ys 0 := by
  induction xs with
  | nil => simp [val15]
  | cons x xs ih =>
    simp only [List.cons_append, val15, List.length_cons]
    rw [val15_shift (xs ++ ys) 1, ih, val15_shift xs 1]
    rw [show 15 * (xs.length + 1) = 15 * 1 + 15 * xs.length by omega, Nat.pow_add]
    simp [Nat.mul_add, Nat.mul_assoc, Nat.add_assoc]

theorem digitsValue_pairs (xs : List Nat) (t : Nat) (h : xs.length % 2 = 0) :
    digitsValue (pairVals xs ++ [t]) = val15 xs 0 + 2 ^ (15 * xs.length) * t := by
  induction xs using pairVals.induct with
  | case1 a b rest ih =>
    simp only [List.length_cons] at h
    simp only [pairVals, List.cons_append, digitsValue, List.length_cons]
    rw [ih (by omega), val15, val15, val15_shift rest 2]
    rw [show 15 * (rest.length + 1 + 1) = 30 + 15 * rest.length by omega, Nat.pow_add]
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.add_assoc, Nat.mul_comm, Nat.mul_left_comm]
  | case2 xs hxs =>
    match xs, hxs with
    | [], _ => simp [pairVals, digitsValue, val15]
    | [a], _ => simp at h
    | _ :: _ :: _, h' => exact absurd rfl (h' _ _ _)

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem b15_lt (m : Nat) : ∀ a ∈ b15 m, a < 2 ^ 15 := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    rw [b15]; split
    · simp
    · intro a ha
      simp only [List.mem_cons] at ha
      rcases ha with rfl | ha
      · omega
      · exact ih _ (by omega) a ha

theorem val15_b15 (m : Nat) : val15 (b15 m) 0 = m := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    rw [b15]; split
    · simp [val15]; omega
    · rw [val15, val15_shift, ih _ (by omega)]; omega

theorem b15_last (m : Nat) (h : 0 < m) (i : Nat) (hi : i < (b15 m).length)
    (hl : i = (b15 m).length - 1) : (b15 m)[i] ≠ 0 := by
  induction m using Nat.strongRecOn generalizing i with
  | ind m ih =>
    have e : b15 m = m % 2 ^ 15 :: b15 (m / 2 ^ 15) := by rw [b15]; simp [show m ≠ 0 by omega]
    by_cases hq : m / 2 ^ 15 = 0
    · have : b15 (m / 2 ^ 15) = [] := by rw [hq, b15]; simp
      simp only [e, this, List.length_cons, List.length_nil] at hi hl ⊢
      subst hl; simp; omega
    · simp only [e, List.length_cons] at hi hl ⊢
      match i, hi, hl with
      | 0, _, hl => 
        have : (b15 (m / 2 ^ 15)).length ≠ 0 := by
          rw [b15]; simp [hq]
        omega
      | j + 1, hi, hl =>
        simp only [List.getElem_cons_succ]
        exact ih _ (by omega) (by omega) j (by omega) (by omega)

theorem rPyLong_reads (x : Int) (hx : x ≠ 0) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    Reads rPyLong (longPayload x) x := by
  have hpos : 0 < x.natAbs := by omega
  have hL0 : 0 < (b15 x.natAbs).length := by rw [b15]; simp [show x.natAbs ≠ 0 by omega]
  have hlt := b15_lt x.natAbs
  have hsplit := List.take_append_drop (2 * (((b15 x.natAbs).length - 1) / 2)) (b15 x.natAbs)
  have hlast := b15_last x.natAbs hpos
  have hval := val15_b15 x.natAbs
  unfold longPayload
  generalize b15 x.natAbs = B at *
  generalize hq : ((B.length - 1) / 2) = q at *
  generalize hds : B.take (2 * q) = ds at *
  generalize hts : B.drop (2 * q) = ts at *
  have hdsl : ds.length = 2 * q := by rw [← hds]; simp; omega
  have htsl : ts.length = 1 + (B.length - 1) % 2 := by rw [← hts]; simp; omega
  have hn1 : (if x < 0 then -(B.length : Int) else B.length).natAbs = B.length := by split <;> omega
  have hsz : ¬ ((if x < 0 then -(B.length : Int) else B.length) < -size32Max ∨
      (if x < 0 then -(B.length : Int) else B.length) > size32Max) := by
    simp only [size32Max] at hl ⊢; split <;> omega
  have r1 := rLong_reads (if x < 0 then -(B.length : Int) else B.length)
    (by simp only [size32Max] at hl ⊢; split <;> omega)
    (by simp only [size32Max] at hl ⊢; split <;> omega)
  have r2 := lowDigits_reads q ds hdsl (fun a ha => hlt a (by rw [← hds] at ha; exact List.mem_of_mem_take ha))
  have r3 := digitShorts_reads true (1 + (B.length - 1) % 2) ts 0 0
    (fun a ha => hlt a (by rw [← hts] at ha; exact List.mem_of_mem_drop ha))
    (fun i hi _ hj => by
      have := hlast (2 * q + i) (by omega) (by omega)
      subst hts; simp only [List.getElem_drop]; exact this)
  rw [htsl] at r3
  have hmag : digitsValue (pairVals ds ++ [0 + val15 ts 0]) = x.natAbs := by
    rw [digitsValue_pairs ds _ (by omega), Nat.zero_add, ← val15_append, hsplit, hval]
  rw [show B.flatMap shortLE = ds.flatMap shortLE ++ ts.flatMap shortLE by
    rw [← hsplit, List.flatMap_append]]
  unfold rPyLong
  refine r1.bind ?_
  dsimp only
  rw [if_neg hsz]
  rw [hn1]
  have e1 : (1 + Int.tdiv ((B.length : Int) - 1) (marshalRatio : Int)).toNat - 1 = q := by
    simp only [marshalRatio]; rw [Int.tdiv_eq_ediv_of_nonneg (by omega)]; omega
  have e2 : (1 + Int.tmod ((B.length : Int) - 1) (marshalRatio : Int)).toNat = 1 + (B.length - 1) % 2 := by
    simp only [marshalRatio]; rw [Int.tmod_eq_emod_of_nonneg (by omega)]; omega
  rw [e1, e2]
  have hv : (if (if x < 0 then -((B.length : Nat) : Int) else ((B.length : Nat) : Int)) < 0
      then -((digitsValue (pairVals ds ++ [0 + val15 ts 0]) : Nat) : Int)
      else ((digitsValue (pairVals ds ++ [0 + val15 ts 0]) : Nat) : Int)) = x := by
    rw [hmag]; split <;> split <;> omega
  let g : List Nat → Nat → Int := fun lows top =>
    if (if x < 0 then -((B.length : Nat) : Int) else ((B.length : Nat) : Int)) < 0
      then -((digitsValue (lows ++ [top]) : Nat) : Int)
      else ((digitsValue (lows ++ [top]) : Nat) : Int)
  have i3 := (r3.bind (f := fun top => (Pure.pure (g (pairVals ds) top) : RM Int)) (Reads.pure _)).congr
      (List.append_nil _)
  have i4 := r2.bind (f := fun lows => do
    let top ← digitShorts true (1 + (B.length - 1) % 2) (1 + (B.length - 1) % 2) 0 0
    Pure.pure (g lows top)) i3
  have hv' : g (pairVals ds) (0 + val15 ts 0) = x := hv
  rw [hv'] at i4
  exact i4

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

/-- What `w_complex_object` writes for an int, with `flag` 0 or `0x80`. -/
def intBytes (x : Int) (flag : Nat) : List Nat :=
  if fitsLong x ∧ ¬ (x / 2 ^ 31 ≠ 0 ∧ x / 2 ^ 31 ≠ -1) then (105 + flag) :: longLE x
  else (108 + flag) :: longPayload x

theorem wPyLong_writes (x : Int) (flag : Nat) (hf : flag ≤ 128) (hx : x ≠ 0)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    Writes (wPyLong x flag) ((108 + flag) :: longPayload x) := by
  unfold wPyLong
  rw [if_neg hx]
  have := (wByte_writes (108 + flag)).seq
    (show Writes (if fitsLong x = true then wPyLongValue x else wPyLongDigits x) (longPayload x) by
      split
      · exact wPyLongValue_writes x hx
      · exact wPyLongDigits_writes x hx hl)
  refine this.congr ?_
  simp; omega

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem rByte_run (s : RSt) (c : Nat) (rest : List Nat) (hs : s.data.drop s.pos = c :: rest) (hc : c < 256) :
    rByte.run s = .ok (c, { s with pos := s.pos + 1 }) := by
  have hlt : s.pos < s.data.length := by
    have := congrArg List.length hs; simp at this; omega
  have hget : s.data.getD s.pos 0 = c := by
    have := congrArg (·.head?) hs
    simp [List.head?_drop] at this
    simp [List.getD, this]
  unfold rByte
  simp only [StateT.run_bind, StateT.run_get, pure_bind, hlt, ite_true]
  rw [hget, Nat.mod_eq_of_lt hc]; rfl

theorem rCode_run (s : RSt) (c : Nat) (rest : List Nat) (hs : s.data.drop s.pos = c :: rest) (hc : c < 256) :
    rCode.run s = .ok (c, { s with pos := s.pos + 1 }) := by
  have h := rByte_run s c rest hs hc
  unfold rCode
  show tryCatchThe PyExc (rByte.run s) _ = _
  rw [h]; rfl

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem Reads.run_bind {α β : Type} {m : RM α} {b : List Nat} {a : α} (h : Reads m b a) (k : α → RM β)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = b ++ rest) :
    (m >>= k).run s = (k a).run { s with pos := s.pos + b.length } := by
  rw [StateT.run_bind, h s rest hs]; rfl

theorem alloc_ref_run (o : Obj) (f : Bool) (t : RSt) :
    (StateT.bind (alloc o) fun v => some <$> rRefIf f v).run t =
      .ok (some (.ref t.heap.length),
        { t with heap := t.heap ++ [o], refs := if f then t.refs ++ [some (.ref t.heap.length)] else t.refs }) := by
  cases f <;> rfl

theorem drop_succ_of (s : RSt) (c : Nat) (rest : List Nat) (hs : s.data.drop s.pos = c :: rest) :
    s.data.drop (s.pos + 1) = rest := by
  rw [← List.drop_drop, hs]; rfl

theorem rObject_int (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (x : Int) (f : Bool)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = intBytes x (if f then 128 else 0) ++ rest) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + (intBytes x (if f then 128 else 0)).length,
               heap := s.heap ++ [.int x],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  unfold intBytes at hs ⊢
  split
  · rename_i hfit
    rw [if_pos hfit] at hs
    have hlo : -(2 ^ 31) ≤ x ∧ x < 2 ^ 31 := by omega
    cases f <;> simp only [Bool.false_eq_true, ite_false, ite_true, List.cons_append] at hs ⊢
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs (by omega)]
      simp only [hdep, ite_false]
      simp only [bind, Except.bind, Nat.reduceAdd, Nat.reduceMod]
      have hs' := drop_succ_of s _ _ hs
      have := Reads.run_bind (rLong_reads x hlo.1 hlo.2)
        (fun n => StateT.bind (alloc (Obj.int n)) fun v => some <$> rRefIf (decide (105 ≥ 128)) v)
        { s with pos := s.pos + 1 } rest hs'
      erw [this, alloc_ref_run]
      simp [longLE, Nat.add_assoc]; try omega
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs (by omega)]
      simp only [hdep, ite_false]
      simp only [bind, Except.bind, Nat.reduceAdd, Nat.reduceMod]
      have hs' := drop_succ_of s _ _ hs
      have := Reads.run_bind (rLong_reads x hlo.1 hlo.2)
        (fun n => StateT.bind (alloc (Obj.int n)) fun v => some <$> rRefIf (decide (233 ≥ 128)) v)
        { s with pos := s.pos + 1 } rest hs'
      erw [this, alloc_ref_run]
      simp [longLE, Nat.add_assoc]; try omega
  · rename_i hfit
    rw [if_neg hfit] at hs
    have hx0 : x ≠ 0 := by intro h; subst h; simp [fitsLong] at hfit
    cases f <;> simp only [Bool.false_eq_true, ite_false, ite_true, List.cons_append] at hs ⊢
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs (by omega)]
      simp only [hdep, ite_false]
      simp only [bind, Except.bind, Nat.reduceAdd, Nat.reduceMod]
      have hs' := drop_succ_of s _ _ hs
      have := Reads.run_bind (rPyLong_reads x hx0 hl)
        (fun n => StateT.bind (alloc (Obj.int n)) fun v => some <$> rRefIf (decide (108 ≥ 128)) v)
        { s with pos := s.pos + 1 } rest hs'
      erw [this, alloc_ref_run]
      simp [longLE, Nat.add_assoc]; try omega
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs (by omega)]
      simp only [hdep, ite_false]
      simp only [bind, Except.bind, Nat.reduceAdd, Nat.reduceMod]
      have hs' := drop_succ_of s _ _ hs
      have := Reads.run_bind (rPyLong_reads x hx0 hl)
        (fun n => StateT.bind (alloc (Obj.int n)) fun v => some <$> rRefIf (decide (236 ≥ 128)) v)
        { s with pos := s.pos + 1 } rest hs'
      erw [this, alloc_ref_run]
      simp [longLE, Nat.add_assoc]; try omega

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem loads_intBytes (cfg : Cfg) (x : Int) (f : Bool)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    loadsCore cfg (intBytes x (if f then 128 else 0)) = .ok (.ref 0, [.int x]) := by
  unfold loadsCore readObjectCore loadsFuel
  rw [show 4 * (intBytes x (if f then 128 else 0)).length + 8
      = (4 * (intBytes x (if f then 128 else 0)).length + 7) + 1 by omega]
  have := rObject_int cfg (4 * (intBytes x (if f then 128 else 0)).length + 7) 0 (by simp [maxDepth]) x f hl
    { data := intBytes x (if f then 128 else 0) } [] (by simp)
  simp only [StateT.run_bind]
  rw [this]
  rfl

theorem wInt_writes (x : Int) (flag : Nat) (hf : flag ≤ 128)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    Writes (if !fitsLong x then wPyLong x flag
      else if x / 2 ^ 31 ≠ 0 ∧ x / 2 ^ 31 ≠ -1 then wPyLong x flag
      else do wByte (105 + flag); wLong x) (intBytes x flag) := by
  unfold intBytes
  by_cases h1 : fitsLong x = true
  · by_cases h2 : x / 2 ^ 31 ≠ 0 ∧ x / 2 ^ 31 ≠ -1
    · have hx0 : x ≠ 0 := by intro h; subst h; simp at h2
      rw [if_neg (by simp [h1]), if_pos h2, if_neg (by intro h; exact h.2 h2)]
      exact wPyLong_writes x flag hf hx0 hl
    · simp only [h1, h2, Bool.not_true, Bool.false_eq_true, ite_false, not_false_eq_true, and_self,
        ite_true]
      exact ((wByte_writes _).seq (wLong_writes x)).congr (by simp; omega)
  · have hx0 : x ≠ 0 := by intro h; subst h; simp [fitsLong] at h1
    simp only [h1, Bool.not_false, ite_true, false_and, ite_false]
    exact wPyLong_writes x flag hf hx0 hl

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem wComplexObject_int (cfg : WCfg) (h : Heap) (a : Nat) (x : Int) (hx : h.get a = .int x)
    (version : Int) (allowCode : Bool) (fuel d c : Nat) (sh : Bool) (flag : Nat) (hf : flag ≤ 128)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    Writes (wComplexObject cfg h version allowCode (fuel + 1) d c sh (.ref a) flag) (intBytes x flag) := by
  rw [wComplexObject]
  simp only [hx]
  exact wInt_writes x flag hf hl

theorem wRef_int (cfg : WCfg) (h : Heap) (a : Nat) (x : Int) (hx : h.get a = .int x) (version : Int) :
    ∃ (f : Bool) (t : WSt), (wRef cfg h false version (.ref a)).run
      { table := if version ≥ 3 then some [] else none } = .ok (some (if f then 128 else 0), t) ∧ t.out = [] := by
  unfold wRef
  by_cases hv : version ≥ 3
  · have hi : isInternedStr h (.ref a) = false := by simp [isInternedStr, hx]
    have hm : marksIncomplete h (.ref a) = false := by simp [marksIncomplete, hx]
    by_cases hu : cfg.unique (.ref a) = true
    · exact ⟨false, _, by simp [hv, hu, hi, show ¬ version < 3 by omega]; rfl, rfl⟩
    · exact ⟨true, _, by simp [hv, hu, hi, hm, tableGet, show ¬ version < 3 by omega, bit31]; rfl, rfl⟩
  · exact ⟨false, _, by simp [hv]; rfl, rfl⟩

theorem dumps_int (cfg : WCfg) (h : Heap) (a : Nat) (x : Int) (hx : h.get a = .int x)
    (version : Int) (allowCode : Bool) (hst : 1 ≤ cfg.stack)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    ∃ f : Bool, dumpsCore cfg h (.ref a) version allowCode = .ok (intBytes x (if f then 128 else 0)) := by
  have hc : ¬ (0 + 1 > cfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  unfold dumpsCore dumpsFuel
  rw [show 3 * cfg.stack + 6 = (3 * cfg.stack + 4) + 1 + 1 by omega]
  rw [wObject]
  simp only [StateT.run_bind, hc, hd, ite_false]
  obtain ⟨f, t, hr, ht⟩ := wRef_int cfg h a x hx version
  refine ⟨f, ?_⟩
  rw [hr]
  have := wComplexObject_int cfg h a x hx version allowCode (3 * cfg.stack + 4) (0 + 1) (0 + 1) false
    (if f then 128 else 0) (by split <;> omega) hl t
  simp only [bind, Except.bind]
  rw [this]
  simp [ht]

end PyLean.Pickle.Marshal

namespace PyLean.Pickle.Marshal
open PyLean

theorem b15_length_le (m k : Nat) (h : m < 2 ^ (15 * k)) : (b15 m).length ≤ k := by
  induction k generalizing m with
  | zero => rw [b15]; simp at h; simp [h]
  | succ k ih =>
    rw [b15]; split
    · simp
    · simp only [List.length_cons]
      have : m / 2 ^ 15 < 2 ^ (15 * k) := by
        rw [Nat.div_lt_iff_lt_mul (by omega), ← Nat.pow_add]
        rw [show 15 * k + 15 = 15 * (k + 1) by omega]; exact h
      have := ih _ this; omega

/-- **The two long paths of `w_PyLong` agree.** For every nonzero `x` that fits in a C `long`
(the `!long_export.digits` path is taken only then), writing from the digit array instead
(:333-374) produces the same bytes from every writer state. Both are `longPayload x`. -/
def MarshalLongPathsAgree : Prop :=
  ∀ x : Int, x ≠ 0 → fitsLong x = true → ∀ s : WSt, (wPyLongValue x).run s = (wPyLongDigits x).run s

theorem marshalLongPathsAgree_proven : MarshalLongPathsAgree := by
  intro x hx hfit s
  have hl : ((b15 x.natAbs).length : Int) ≤ size32Max := by
    have : x.natAbs < 2 ^ (15 * 5) := by simp [fitsLong] at hfit; omega
    have := b15_length_le _ 5 this
    simp [size32Max]; omega
  rw [wPyLongValue_writes x hx s, wPyLongDigits_writes x hx hl s]

/-- **Every int survives `marshal.dumps` then `marshal.loads`.** For any int object `x` in any
heap, any `version`, `allow_code`, writer uniqueness oracle and reader allocation cap, given a C
stack with room for one `w_object` frame, `dumpsCore` succeeds and `loads` of its output returns a
fresh int `x` (the only object in the new heap). Hypothesis on size (an implementation limit,
not assumed away silently): `|x| < 2 ^ (15 * (2 ^ 31 - 1))`, the most base-`2 ^ 15` digits a
`TYPE_LONG` count can hold; beyond it `w_PyLong` reports an unmarshallable object (:340-344). -/
def MarshalIntRoundtrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (x : Int) (version : Int) (allowCode : Bool),
    h.get a = .int x → 1 ≤ wcfg.stack → x.natAbs < 2 ^ (15 * size32Max.toNat) →
    ∃ b, dumpsCore wcfg h (.ref a) version allowCode = .ok b ∧ loadsCore cfg b = .ok (.ref 0, [.int x])

theorem marshalIntRoundtrip_proven : MarshalIntRoundtrip := by
  intro wcfg cfg h a x version allowCode hx hst hbig
  have hl : ((b15 x.natAbs).length : Int) ≤ size32Max := by
    have := b15_length_le _ _ hbig; simp only [size32Max] at this ⊢; omega
  obtain ⟨f, hd⟩ := dumps_int wcfg h a x hx version allowCode hst hl
  exact ⟨_, hd, loads_intBytes cfg x f hl⟩

end PyLean.Pickle.Marshal
