import PyLean.Pickle.Marshal.WriterContainers

/-!
# The sort of a set's keys

`w_complex_object` writes a set's elements in the order of `sorted(v, key=marshal.dumps)` (marshal.c:681-735).
For keys whose dumps are single bytes (the atoms) the order is the order of those bytes: `sortKeys` returns a
permutation of its input whose bytes are in ascending order.
-/

namespace PyLean.Pickle.Marshal
open PyLean

abbrev Key := List Nat × Nat × Val

/-- The byte of a key whose dump is one byte. -/
def keyByte (t : Key) : Nat := t.1.headD 0

theorem insertKey_perm (x : Key) : ∀ l : List Key, (sortKeys.insertKey x l).Perm (x :: l)
  | [] => by simp [sortKeys.insertKey]
  | y :: ys => by
    unfold sortKeys.insertKey
    split
    · exact List.Perm.refl _
    · exact ((insertKey_perm x ys).cons y).trans (List.Perm.swap x y ys)

theorem keyLt_byte (x y : Key) (hx : x.1.length = 1) (hy : y.1.length = 1) :
    keyLt x y = true → keyByte x ≤ keyByte y := by
  obtain ⟨dx, ix, vx⟩ := x
  obtain ⟨dy, iy, vy⟩ := y
  simp only [keyByte] at *
  match dx, dy, hx, hy with
  | [a], [b], _, _ =>
    simp [keyLt, bytesLt]
    omega

theorem keyLt_false_byte (x y : Key) (hx : x.1.length = 1) (hy : y.1.length = 1) :
    keyLt x y = false → keyByte y ≤ keyByte x := by
  obtain ⟨dx, ix, vx⟩ := x
  obtain ⟨dy, iy, vy⟩ := y
  simp only [keyByte] at *
  match dx, dy, hx, hy with
  | [a], [b], _, _ =>
    simp [keyLt, bytesLt]
    omega

theorem insertKey_sorted (x : Key) (hx : x.1.length = 1) :
    ∀ l : List Key, (∀ t ∈ l, t.1.length = 1) → l.Pairwise (fun a b => keyByte a ≤ keyByte b) →
      (sortKeys.insertKey x l).Pairwise (fun a b => keyByte a ≤ keyByte b)
  | [], _, _ => by simp [sortKeys.insertKey]
  | y :: ys, hl, hs => by
    have hy := hl y (by simp)
    have hys : ∀ t ∈ ys, t.1.length = 1 := fun t ht => hl t (by simp [ht])
    unfold sortKeys.insertKey
    by_cases hk : keyLt x y = true
    · simp only [hk, ite_true]
      refine List.Pairwise.cons ?_ hs
      intro b hb
      have hyb := keyLt_byte x y hx hy hk
      rcases List.mem_cons.mp hb with hby | hb'
      · rw [hby]; exact hyb
      · exact Nat.le_trans hyb ((List.pairwise_cons.mp hs).1 b hb')
    · have hk' : keyLt x y = false := by simpa using hk
      simp only [hk', Bool.false_eq_true, ite_false]
      have ih := insertKey_sorted x hx ys hys (List.pairwise_cons.mp hs).2
      refine List.Pairwise.cons ?_ ih
      intro b hb
      have hp := (insertKey_perm x ys).mem_iff.mp hb
      rcases List.mem_cons.mp hp with hbx | hb'
      · rw [hbx]; exact keyLt_false_byte x y hx hy hk'
      · exact (List.pairwise_cons.mp hs).1 b hb'

theorem sortKeys_sorted_perm (items : List Key) (hl : ∀ t ∈ items, t.1.length = 1) :
    (sortKeys items).Perm items ∧ (sortKeys items).Pairwise (fun a b => keyByte a ≤ keyByte b) := by
  induction items with
  | nil => simp [sortKeys]
  | cons x xs ih =>
    have hx := hl x (by simp)
    have hxs : ∀ t ∈ xs, t.1.length = 1 := fun t ht => hl t (by simp [ht])
    obtain ⟨ihp, ihs⟩ := ih hxs
    have e : sortKeys (x :: xs) = sortKeys.insertKey x (sortKeys xs) := by
      simp [sortKeys, List.foldr]
    rw [e]
    refine ⟨(insertKey_perm x _).trans (ihp.cons x), ?_⟩
    exact insertKey_sorted x hx _ (fun t ht => hxs t (ihp.mem_iff.mp ht)) ihs

end PyLean.Pickle.Marshal
