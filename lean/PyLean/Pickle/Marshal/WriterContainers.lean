import PyLean.Pickle.Marshal.WriterTypes

/-!
# `w_complex_object`: tuples and lists of atoms

The header `w_complex_object` writes for a tuple (`)` with a one-byte count from version 4 and below 256
items, `(` with a 32-bit count otherwise) and for a list (`[` and a 32-bit count), followed by its items,
here for every length and every atom: `NULL` (`0`), `None`, `StopIteration`, `Ellipsis`, `False`, `True`.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- The byte `w_object` writes for an atom, none for anything else. -/
def atomByte : Option Val → Option Nat
  | none => some 48
  | some .none => some 78
  | some .stopIter => some 83
  | some .ellipsis => some 46
  | some .false => some 70
  | some .true => some 84
  | _ => none

theorem wObject_atom_writes (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (sh : Bool) (x : Option Val) (b : Nat)
    (hx : atomByte x = some b) :
    Writes (wObject cfg h version ac (fuel + 1) depth cstack sh x) [b % 256] := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s
  rw [wObject]
  simp only [StateT.run_bind, hc', hd', ite_false]
  rcases x with _ | _ | _ | _ | _ | _ | a
  all_goals first
    | (simp [atomByte] at hx; subst hx; exact wByte_writes _ s)
    | (simp [atomByte] at hx)

/-- The bytes of a list of atoms. -/
def atomBytes (xs : List (Option Val)) : List Nat := xs.filterMap fun x => (atomByte x).map (· % 256)

theorem forM_atoms_writes (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (sh : Bool) (xs : List (Option Val))
    (hx : ∀ x ∈ xs, (atomByte x).isSome) :
    WritesOut (xs.forM fun x => wObject cfg h version ac (fuel + 1) depth cstack sh x) (atomBytes xs) := by
  induction xs with
  | nil => exact (Writes.pure).out
  | cons x xs ih =>
    obtain ⟨b, hb⟩ : ∃ b, atomByte x = some b := by
      have := hx x (by simp)
      cases hh : atomByte x with
      | none => simp [hh] at this
      | some b => exact ⟨b, rfl⟩
    have hw := (wObject_atom_writes cfg h version ac fuel depth cstack hd hc sh x b hb).out
    have ih' := ih (fun y hy => hx y (by simp [hy]))
    have := hw.seq ih'
    refine WritesOut.congr (m := (do (wObject cfg h version ac (fuel + 1) depth cstack sh x); xs.forM _)) this ?_
    simp [atomBytes, hb]

/-- The header of a tuple: `)` and a count byte from version 4 below 256 items, `(` and a 32-bit count. -/
def tupleHeader (version : Int) (n f : Nat) : List Nat :=
  if version ≥ 4 ∧ n < 256 then [41 + f, n] else (40 + f) :: longLE n

theorem dumps_tuple_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (items : List (Option Val))
    (hx : h.get a = .tuple items) (hat : ∀ x ∈ items, (atomByte x).isSome)
    (hn : (items.length : Int) ≤ size32Max) (version : Int) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok (tupleHeader version items.length f ++ atomBytes items) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => tupleHeader version items.length f ++ atomBytes items) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  have hit := forM_atoms_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
    (by simp [maxDepth]) (by omega) false items hat
  rw [wComplexObject]
  simp only [hx]
  unfold tupleHeader
  by_cases hv : version ≥ 4 ∧ items.length < 256
  · simp only [hv, and_self, decide_true, Bool.and_true, ite_true]
    have := ((Writes.out (wByte_writes (41 + f))).seq
      ((Writes.out (wByte_writes items.length)).seq hit))
    refine WritesOut.congr (this) ?_
    have hm : items.length % 256 = items.length := Nat.mod_eq_of_lt hv.2
    simp [hm]; omega
  · simp only [hv, ite_false]
    have hv' : ¬ (decide (version ≥ 4) && decide (items.length < 256)) = true := by simpa using hv
    have := ((Writes.out (wByte_writes (40 + f))).seq
      ((Writes.out (wSize_writes items.length hn)).seq hit))
    simp only [hv']
    refine WritesOut.congr this ?_
    simp; omega

theorem dumps_list_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (items : List (Option Val))
    (hx : h.get a = .list items) (hat : ∀ x ∈ items, (atomByte x).isSome)
    (hn : (items.length : Int) ≤ size32Max) (version : Int) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((91 + f) :: (longLE items.length ++ atomBytes items)) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => (91 + f) :: (longLE items.length ++ atomBytes items)) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  have hit := forM_atoms_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
    (by simp [maxDepth]) (by omega) false items hat
  rw [wComplexObject]
  simp only [hx]
  have := ((Writes.out (wByte_writes (91 + f))).seq
    ((Writes.out (wSize_writes items.length hn)).seq hit))
  refine WritesOut.congr this ?_
  simp; omega

/-- **Tuples and lists of atoms.** For every length within `SIZE32_MAX` and every list of atoms (`NULL`,
`None`, `StopIteration`, `Ellipsis`, `False`, `True`), with room for two C frames, `marshal.dumps` writes the
header and then each atom's byte in order: a tuple is `)` and a count byte (from version 4, below 256 items) or
`(` and a 32-bit count, a list is `[` and a 32-bit count, each with `FLAG_REF` if `w_ref` asked for it. -/
def WriterContainers : Prop :=
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (items : List (Option Val)), h.get a = .tuple items →
    (∀ x ∈ items, (atomByte x).isSome) → (items.length : Int) ≤ size32Max →
    ∀ (version : Int) (ac : Bool), 2 ≤ wcfg.stack →
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok (tupleHeader version items.length f ++ atomBytes items)) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (items : List (Option Val)), h.get a = .list items →
    (∀ x ∈ items, (atomByte x).isSome) → (items.length : Int) ≤ size32Max →
    ∀ (version : Int) (ac : Bool), 2 ≤ wcfg.stack →
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((91 + f) :: (longLE items.length ++ atomBytes items)))

theorem writerContainers_proven : WriterContainers :=
  ⟨fun wcfg h a items hx hat hn version ac hst => dumps_tuple_atoms wcfg h a items hx hat hn version ac hst,
   fun wcfg h a items hx hat hn version ac hst => dumps_list_atoms wcfg h a items hx hat hn version ac hst⟩

end PyLean.Pickle.Marshal
