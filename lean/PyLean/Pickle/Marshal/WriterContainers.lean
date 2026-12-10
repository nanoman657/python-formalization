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

/-- The items of a dict, as the flat list of keys and values `w_complex_object` writes. -/
def pairItems (kvs : List (Val × Val)) : List (Option Val) := kvs.flatMap fun (k, x) => [some k, some x]

theorem pairs_writes (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (sh : Bool) (kvs : List (Val × Val))
    (hx : ∀ x ∈ pairItems kvs, (atomByte x).isSome) :
    WritesOut (kvs.forM fun (k, x) => do
        wObject cfg h version ac (fuel + 1) depth cstack sh (some k)
        wObject cfg h version ac (fuel + 1) depth cstack sh (some x)) (atomBytes (pairItems kvs)) := by
  induction kvs with
  | nil => exact (Writes.pure).out
  | cons kx kvs ih =>
    obtain ⟨k, x⟩ := kx
    have hk := hx (some k) (by simp [pairItems])
    have hv := hx (some x) (by simp [pairItems])
    obtain ⟨bk, hbk⟩ : ∃ b, atomByte (some k) = some b := by
      cases hh : atomByte (some k) with
      | none => simp [hh] at hk
      | some b => exact ⟨b, rfl⟩
    obtain ⟨bx, hbx⟩ : ∃ b, atomByte (some x) = some b := by
      cases hh : atomByte (some x) with
      | none => simp [hh] at hv
      | some b => exact ⟨b, rfl⟩
    have w1 := (wObject_atom_writes cfg h version ac fuel depth cstack hd hc sh (some k) bk hbk).out
    have w2 := (wObject_atom_writes cfg h version ac fuel depth cstack hd hc sh (some x) bx hbx).out
    have ih' := ih (fun y hy => hx y (by
      unfold pairItems at hy ⊢
      simp only [List.flatMap_cons, List.mem_append]
      exact Or.inr hy))
    have := (w1.seq w2).seq ih'
    refine WritesOut.congr (m := (do (do wObject cfg h version ac (fuel + 1) depth cstack sh (some k)
                                         wObject cfg h version ac (fuel + 1) depth cstack sh (some x))
                                     (kvs.forM fun (k, x) => do
                                       wObject cfg h version ac (fuel + 1) depth cstack sh (some k)
                                       wObject cfg h version ac (fuel + 1) depth cstack sh (some x)))) this ?_
    simp [atomBytes, pairItems, hbk, hbx]

theorem dumps_dict_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (kvs : List (Val × Val))
    (hx : h.get a = .dict kvs) (hat : ∀ x ∈ pairItems kvs, (atomByte x).isSome) (version : Int) (ac : Bool)
    (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((123 + f) :: (atomBytes (pairItems kvs) ++ [48])) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => (123 + f) :: (atomBytes (pairItems kvs) ++ [48])) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  have hit := pairs_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
    (by simp [maxDepth]) (by omega) false kvs hat
  have hnull := (wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
    (by simp [maxDepth]) (by omega) false none 48 rfl).out
  rw [wComplexObject]
  simp only [hx]
  have := ((Writes.out (wByte_writes (123 + f))).seq (hit.seq hnull))
  refine WritesOut.congr this ?_
  simp; omega

theorem dumps_slice_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (s t u : Val) (bs bt bu : Nat)
    (hx : h.get a = .slice s t u) (hs : atomByte (some s) = some bs) (ht : atomByte (some t) = some bt)
    (hu : atomByte (some u) = some bu) (version : Int) (hv : 5 ≤ version) (ac : Bool)
    (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((58 + f) :: [bs % 256, bt % 256, bu % 256]) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => (58 + f) :: [bs % 256, bt % 256, bu % 256]) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  have w := fun (x : Val) (b : Nat) (hb : atomByte (some x) = some b) =>
    (wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) (by simp [maxDepth])
      (by omega) false (some x) b hb).out
  rw [wComplexObject]
  have hv' : ¬ version < 5 := by omega
  simp only [hx, hv', ite_false]
  have := ((Writes.out (wByte_writes (58 + f))).seq ((w s bs hs).seq ((w t bt ht).seq
    ((w u bu hu).seq (wComplete_out wcfg false version (.ref a))))))
  refine WritesOut.congr this ?_
  simp; omega

theorem dumps_frozendict_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (kvs : List (Val × Val))
    (hx : h.get a = .frozendict kvs) (hat : ∀ x ∈ pairItems kvs, (atomByte x).isSome) (version : Int)
    (hv : 6 ≤ version) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((125 + f) :: (atomBytes (pairItems kvs) ++ [48])) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => (125 + f) :: (atomBytes (pairItems kvs) ++ [48])) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  have hit := pairs_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
    (by simp [maxDepth]) (by omega) false kvs hat
  have hnull := (wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
    (by simp [maxDepth]) (by omega) false none 48 rfl).out
  rw [wComplexObject]
  have hv' : ¬ version < 6 := by omega
  simp only [hx, hv', ite_false]
  have := ((Writes.out (wByte_writes (125 + f))).seq (hit.seq (hnull.seq
    (wComplete_out wcfg false version (.ref a)))))
  refine WritesOut.congr this ?_
  simp; omega

end PyLean.Pickle.Marshal
