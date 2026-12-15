import PyLean.Pickle.Marshal.SetSort

/-!
# Sets and frozensets of atoms

`marshal.dumps` writes a set's elements in the order of `sorted(v, key=marshal.dumps)` (marshal.c:654-713).
For atoms (whose dumps are one byte) that is ascending byte order: the item bytes are a permutation of the atoms'
bytes, sorted.
-/

namespace PyLean.Pickle.Marshal
open PyLean

theorem forIn_ok_of_step {α γ : Type} (xs : List α) (F : α → γ → WM (ForInStep γ)) (g : α → γ → γ)
    (hF : ∀ x ∈ xs, ∀ r s, (F x r).run s = .ok (.yield (g x r), s)) (init : γ) (s : WSt) :
    (forIn xs init F).run s = .ok (xs.foldl (fun r x => g x r) init, s) := by
  induction xs generalizing init with
  | nil => rfl
  | cons x xs ih =>
    rw [List.forIn_cons, StateT.run_bind, hF x (by simp) init s]
    simp only [List.foldl_cons]
    exact ih (fun y hy => hF y (by simp [hy])) _

/-- `forIn_ok_of_step` for a loop whose step is known only while its index `idx` is below `n`, as in the set
branch, whose loop breaks at the entry after its `n`th (marshal.c:667-671). -/
theorem forIn_ok_of_step_lt {α γ : Type} (xs : List α) (F : α → γ → WM (ForInStep γ)) (g : α → γ → γ)
    (idx : γ → Nat) (n : Nat)
    (hF : ∀ x ∈ xs, ∀ r s, idx r < n → (F x r).run s = .ok (.yield (g x r), s))
    (hg : ∀ x r, idx (g x r) = idx r + 1) (init : γ) (hlen : idx init + xs.length ≤ n) (s : WSt) :
    (forIn xs init F).run s = .ok (xs.foldl (fun r x => g x r) init, s) := by
  induction xs generalizing init with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.length_cons] at hlen
    rw [List.forIn_cons, StateT.run_bind, hF x (by simp) init s (by omega)]
    simp only [List.foldl_cons]
    exact ih (fun y hy => hF y (by simp [hy])) _ (by rw [hg]; omega)

/-- The check after the set branch's loop (marshal.c:698) when no entry was left over and `n` were met. -/
theorem setLoop_end (n : Nat) : (false || n != n) = false := by simp

/-- With no hook changing the set, the set branch's loop meets the set's own entries (`setEntries`, Write.lean). -/
theorem setEntries_of_noMutate (audit : Val → AuditRes) (isSet : Bool) :
    ∀ (xs : List Val) (k : Nat), xs.length ≤ k → (∀ x ∈ xs, ∀ r, audit x ≠ .mutate r) →
    setEntries audit isSet k xs = xs
  | [], k, _, _ => by cases k <;> rfl
  | _ :: _, 0, hk, _ => by simp at hk
  | x :: xs, k + 1, hk, hm => by
    have ih := setEntries_of_noMutate audit isSet xs k (by simp at hk; omega)
      (fun y hy => hm y (by simp [hy]))
    cases ha : audit x with
    | mutate r => exact absurd ha (hm x (by simp) r)
    | pass => simp [setEntries, ha, ih]
    | raise e => simp [setEntries, ha, ih]

theorem setEntries_pass (audit : Val → AuditRes) (isSet : Bool) (xs : List Val)
    (h : ∀ x ∈ xs, audit x = .pass) : setEntries audit isSet xs.length xs = xs :=
  setEntries_of_noMutate audit isSet xs xs.length (Nat.le_refl _) (fun x hx r => by rw [h x hx]; simp)

/-- The byte of an atom (`0` for anything else). -/
def aByte (x : Val) : Nat := ((atomByte (some x)).getD 0) % 256

/-- The sort keys of `xs` from index `i`: the one-byte dump, the index, the element. -/
def keysOf : List Val → Nat → List Key
  | [], _ => []
  | x :: xs, i => ([aByte x], i, x) :: keysOf xs (i + 1)

theorem foldl_keys (xs : List Val) (items : List Key) (i : Nat) (c : Bool) :
    xs.foldl (fun (r : List Key × Nat × Bool) x => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2))
      (items, i, c) = (items ++ keysOf xs i, i + xs.length, c) := by
  induction xs generalizing items i with
  | nil => simp [keysOf]
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, keysOf, List.length_cons, List.append_assoc, List.cons_append,
      List.nil_append]
    congr 2
    omega

theorem writeString_atom (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (x : Val) (b : Nat)
    (hb : atomByte (some x) = some b) (hst : 2 ≤ cfg.stack) :
    writeString cfg h version ac (3 * cfg.stack + 4) 1 x = .ok (some [b % 256]) := by
  have hw := wObject_atom_writes cfg h version ac (3 * cfg.stack + 2) 0 1 (by simp [maxDepth]) (by omega)
    true (some x) b hb
  rw [show 3 * cfg.stack + 4 = (3 * cfg.stack + 3) + 1 from rfl, writeString]
  show (match (wObject cfg h version ac (3 * cfg.stack + 2 + 1) 0 1 true (some x)).run
      { table := if version ≥ 3 then some [] else none } with
    | Except.ok (_, s) => Except.ok (some s.out)
    | Except.error (WErr.py e) => Except.error (WErr.py e)
    | Except.error _ => Except.ok none) = _
  rw [hw]
  rfl

theorem keysOf_prop (xs : List Val) (i : Nat) (hat : ∀ x ∈ xs, (atomByte (some x)).isSome) :
    ∀ t ∈ keysOf xs i, t.1.length = 1 ∧ ∃ b, atomByte (some t.2.2) = some b ∧ t.1 = [b % 256] := by
  induction xs generalizing i with
  | nil => simp [keysOf]
  | cons x xs ih =>
    intro t ht
    simp only [keysOf, List.mem_cons] at ht
    rcases ht with rfl | ht
    · obtain ⟨b, hb⟩ : ∃ b, atomByte (some x) = some b := by
        cases hh : atomByte (some x) with
        | none => have := hat x (by simp); simp [hh] at this
        | some b => exact ⟨b, rfl⟩
      exact ⟨rfl, b, hb, by simp [aByte, hb]⟩
    · exact ih (i + 1) (fun y hy => hat y (by simp [hy])) t ht

theorem forIn_writes {α : Type} (ks : List α) (M : α → WM Unit) (bytes : α → List Nat)
    (hM : ∀ t ∈ ks, Writes (M t) (bytes t)) :
    Writes (forIn ks PUnit.unit (fun t _ => do M t; pure (ForInStep.yield PUnit.unit)))
      (ks.flatMap bytes) := by
  induction ks with
  | nil => exact Writes.pure
  | cons t ks ih =>
    rw [List.forIn_cons]
    have h2 := ih (fun u hu => hM u (by simp [hu]))
    intro s
    have e := hM t (by simp) s
    have h3 : ∀ s : WSt, (List.foldlM (fun (_ : PUnit) a => M a) PUnit.unit ks).run s =
        .ok ((), { s with out := s.out ++ ks.flatMap bytes }) := fun s => by simpa using h2 s
    simp [StateT.run_bind, e, h3]
    simp only [bind, Except.bind, List.append_assoc]

/-- A set of `n` elements whose loop meets `n` atoms `ys` (`setEntries`), none of whose audit events raises: the
bytes are `<`, the count `n` and the bytes of `ys`, sorted. With no hook changing the set, `ys` is the set itself;
a hook that removes an element already met, or adds one in a slot the loop has passed, leaves `n` entries. -/
theorem dumps_set_entries (wcfg : WCfg) (h : Heap) (a : Nat) (xs ys : List Val) (version : Int) (ac : Bool)
    (hx : h.get a = .set xs) (hent : setEntries (wcfg.audit · version) true xs.length xs = ys)
    (hlen : ys.length = xs.length) (hat : ∀ x ∈ ys, (atomByte (some x)).isSome)
    (hnr : ∀ x ∈ ys, ∀ e, wcfg.audit x version ≠ .raise e) (hn : (xs.length : Int) ≤ size32Max)
    (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((60 + f) :: (longLE xs.length ++ (sortKeys (keysOf ys 0)).map keyByte)) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => (60 + f) :: (longLE xs.length ++ (sortKeys (keysOf ys 0)).map keyByte)) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  rw [wComplexObject]
  simp only [hx]
  refine WritesOut.congr (b := [(60 + f) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf ys 0)).map keyByte))
    ((Writes.out (wByte_writes (60 + f))).seq
    ((Writes.out (wSize_writes xs.length hn)).seq (b₂ := (sortKeys (keysOf ys 0)).map keyByte) ?_)) ?_
  · intro s
    simp only [hent]
    rw [StateT.run_bind, forIn_ok_of_step_lt ys _
      (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
      (fun _ _ => rfl) ([], 0, false) (by simp; omega) s]
    · rw [foldl_keys]
      simp only [List.nil_append, Nat.zero_add, hlen, setLoop_end, Bool.false_eq_true, ite_false]
      have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
        intro ks; induction ks <;> simp [*]
      have hM : ∀ t ∈ sortKeys (keysOf ys 0),
          Writes (wObject wcfg h version ac (3 * wcfg.stack + 3 + 1) (0 + 1) (0 + 1) true (some t.2.2))
            [keyByte t] := by
        intro t ht
        have hk := keysOf_prop ys 0 hat t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop ys 0 hat u hu).1)).1.mem_iff.mp ht)
        obtain ⟨_, b, hb, ht1⟩ := hk
        have := wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) (by simp [maxDepth])
          (by omega) true (some t.2.2) b hb
        have hkb : keyByte t = b % 256 := by simp [keyByte, ht1]
        rw [hkb]; exact this
      have hw := forIn_writes (sortKeys (keysOf ys 0))
        (fun t => wObject wcfg h version ac (3 * wcfg.stack + 3 + 1) (0 + 1) (0 + 1) true (some t.2.2))
        (fun t => [keyByte t]) hM
      rw [hfm] at hw
      refine ⟨{ s with out := s.out ++ (sortKeys (keysOf ys 0)).map keyByte }, ?_, rfl⟩
      simp only [bind, Except.bind, Nat.zero_add, hlen, setLoop_end, Bool.false_eq_true, ite_false]
      have e := hw s
      have e2 : ∀ (m : WM PUnit), (StateT.bind m (fun _ => (pure () : WM Unit))).run s =
          (m.run s >>= fun p => (pure () : WM Unit).run p.2) := fun m => rfl
      rw [e2]
      erw [e]
      rfl
    · intro x hxs r s' hi
      have hne : (r.2.1 == xs.length) = false := by simp; omega
      have hb := hat x hxs
      obtain ⟨b, hbx⟩ : ∃ b, atomByte (some x) = some b := by
        cases hh : atomByte (some x) with
        | none => simp [hh] at hb
        | some b => exact ⟨b, rfl⟩
      cases hpm : wcfg.audit x version with
      | raise e => exact absurd hpm (hnr x hxs e)
      | pass =>
        simp only [hne, Bool.false_eq_true, ↓reduceIte, liftExcept]
        rw [writeString_atom wcfg h version ac x b hbx hst]
        simp [aByte, hbx]
        rfl
      | mutate rr =>
        simp only [hne, Bool.false_eq_true, ↓reduceIte, liftExcept]
        rw [writeString_atom wcfg h version ac x b hbx hst]
        simp [aByte, hbx]
        rfl
  · simp; omega

theorem dumps_set_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (xs : List Val) (version : Int) (ac : Bool)
    (hx : h.get a = .set xs) (hat : ∀ x ∈ xs, (atomByte (some x)).isSome)
    (hno : ∀ x ∈ xs, wcfg.audit x version = .pass) (hn : (xs.length : Int) ≤ size32Max)
    (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((60 + f) :: (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte)) :=
  dumps_set_entries wcfg h a xs xs version ac hx (setEntries_pass _ _ xs hno) rfl hat
    (fun x hx e => by rw [hno x hx]; simp) hn hst

theorem dumps_frozenset_atoms (wcfg : WCfg) (h : Heap) (a : Nat) (xs : List Val) (version : Int) (ac : Bool)
    (hx : h.get a = .frozenset xs) (hat : ∀ x ∈ xs, (atomByte (some x)).isSome)
    (hno : ∀ x ∈ xs, wcfg.audit x version = .pass) (hn : (xs.length : Int) ≤ size32Max)
    (hst : 2 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((62 + f) :: (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte)) := by
  refine dumps_obj_ok_any wcfg h a version ac (by omega)
    (fun f => (62 + f) :: (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte)) ?_
  intro f hf
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  rw [wComplexObject]
  simp only [hx]
  refine WritesOut.congr (b := [(62 + f) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte))
    ((Writes.out (wByte_writes (62 + f))).seq
    ((Writes.out (wSize_writes xs.length hn)).seq (b₂ := (sortKeys (keysOf xs 0)).map keyByte) ?_)) ?_
  · intro s
    rw [setEntries_pass _ _ xs (fun x hx => hno x hx), StateT.run_bind, forIn_ok_of_step_lt xs _
      (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
      (fun _ _ => rfl) ([], 0, false) (by simp) s]
    · rw [foldl_keys]
      simp only [List.nil_append, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
      have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
        intro ks; induction ks <;> simp [*]
      have hM : ∀ t ∈ sortKeys (keysOf xs 0),
          Writes (wObject wcfg h version ac (3 * wcfg.stack + 3 + 1) (0 + 1) (0 + 1) true (some t.2.2))
            [keyByte t] := by
        intro t ht
        have hk := keysOf_prop xs 0 hat t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop xs 0 hat u hu).1)).1.mem_iff.mp ht)
        obtain ⟨_, b, hb, ht1⟩ := hk
        have := wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) (by simp [maxDepth])
          (by omega) true (some t.2.2) b hb
        have hkb : keyByte t = b % 256 := by simp [keyByte, ht1]
        rw [hkb]; exact this
      have hw := forIn_writes (sortKeys (keysOf xs 0))
        (fun t => wObject wcfg h version ac (3 * wcfg.stack + 3 + 1) (0 + 1) (0 + 1) true (some t.2.2))
        (fun t => [keyByte t]) hM
      rw [hfm] at hw
      refine ⟨{ s with out := s.out ++ (sortKeys (keysOf xs 0)).map keyByte }, ?_, rfl⟩
      simp only [bind, Except.bind, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
      have e := hw s
      have e2 : ∀ (m : WM PUnit), (StateT.bind m (fun _ => (pure () : WM Unit))).run s =
          (m.run s >>= fun p => (pure () : WM Unit).run p.2) := fun m => rfl
      rw [e2]
      erw [e]
      rfl
    · intro x hxs r s' hi
      have hne : (r.2.1 == xs.length) = false := by simp; omega
      have hb := hat x hxs
      obtain ⟨b, hbx⟩ : ∃ b, atomByte (some x) = some b := by
        cases hh : atomByte (some x) with
        | none => simp [hh] at hb
        | some b => exact ⟨b, rfl⟩
      simp only [hne, Bool.false_eq_true, ↓reduceIte, hno x hxs, liftExcept]
      rw [writeString_atom wcfg h version ac x b hbx hst]
      simp [aByte, hbx]
      rfl
  · simp; omega


theorem keysOf_bytes (xs : List Val) (i : Nat) : (keysOf xs i).map keyByte = xs.map aByte := by
  induction xs generalizing i with
  | nil => simp [keysOf]
  | cons x xs ih => simp [keysOf, keyByte, ih]

theorem sorted_out (xs : List Val) (hat : ∀ x ∈ xs, (atomByte (some x)).isSome) :
    ((sortKeys (keysOf xs 0)).map keyByte).Perm (xs.map aByte) ∧
    ((sortKeys (keysOf xs 0)).map keyByte).Pairwise (· ≤ ·) := by
  have hl := fun u hu => (keysOf_prop xs 0 hat u hu).1
  obtain ⟨hp, hs⟩ := sortKeys_sorted_perm (keysOf xs 0) hl
  refine ⟨?_, ?_⟩
  · rw [← keysOf_bytes xs 0]; exact hp.map _
  · exact List.pairwise_map.mpr hs

/-- **Sets and frozensets of atoms.** For every set or frozenset of atoms (`None`, `StopIteration`, `Ellipsis`,
`False`, `True`) of at most `SIZE32_MAX` elements, with no audit hook acting on its elements and room for two C
frames, `marshal.dumps` writes `<` (set) or `>` (frozenset) with `FLAG_REF` if `w_ref` asked for it, a 32-bit
count and the elements' bytes in **ascending byte order**, the order of `sorted(v, key=marshal.dumps)`; the bytes
are those of the elements, as a permutation. -/
def WriterSets : Prop :=
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (xs : List Val) (version : Int) (ac : Bool), h.get a = .set xs →
    (∀ x ∈ xs, (atomByte (some x)).isSome) → (∀ x ∈ xs, wcfg.audit x version = .pass) →
    (xs.length : Int) ≤ size32Max → 2 ≤ wcfg.stack →
    ∃ f out, (f = 0 ∨ f = 128) ∧ out.Perm (xs.map aByte) ∧ out.Pairwise (· ≤ ·) ∧
      dumpsCore wcfg h (.ref a) version ac = .ok ((60 + f) :: (longLE xs.length ++ out))) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (xs : List Val) (version : Int) (ac : Bool), h.get a = .frozenset xs →
    (∀ x ∈ xs, (atomByte (some x)).isSome) → (∀ x ∈ xs, wcfg.audit x version = .pass) →
    (xs.length : Int) ≤ size32Max → 2 ≤ wcfg.stack →
    ∃ f out, (f = 0 ∨ f = 128) ∧ out.Perm (xs.map aByte) ∧ out.Pairwise (· ≤ ·) ∧
      dumpsCore wcfg h (.ref a) version ac = .ok ((62 + f) :: (longLE xs.length ++ out)))

theorem writerSets_proven : WriterSets :=
  ⟨fun wcfg h a xs version ac hx hat hno hn hst => by
    obtain ⟨f, hf, he⟩ := dumps_set_atoms wcfg h a xs version ac hx hat hno hn hst
    exact ⟨f, _, hf, (sorted_out xs hat).1, (sorted_out xs hat).2, he⟩,
   fun wcfg h a xs version ac hx hat hno hn hst => by
    obtain ⟨f, hf, he⟩ := dumps_frozenset_atoms wcfg h a xs version ac hx hat hno hn hst
    exact ⟨f, _, hf, (sorted_out xs hat).1, (sorted_out xs hat).2, he⟩⟩

/-- **Dicts, frozendicts and slices of atoms.** For every dict (any length) whose keys and values are atoms, with room
for two C frames, `marshal.dumps` writes `{` (`FLAG_REF` if `w_ref` asked for it), each key's and value's byte in
order, and `0` (the `NULL` that ends the dict); a frozendict (from version 6) is the same with `}`; a slice
(from version 5) is `:` and the bytes of start, stop and step. -/
def WriterMappings : Prop :=
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (kvs : List (Val × Val)), h.get a = .dict kvs →
    (∀ x ∈ pairItems kvs, (atomByte x).isSome) → ∀ (version : Int) (ac : Bool), 2 ≤ wcfg.stack →
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((123 + f) :: (atomBytes (pairItems kvs) ++ [48]))) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (kvs : List (Val × Val)), h.get a = .frozendict kvs →
    (∀ x ∈ pairItems kvs, (atomByte x).isSome) → ∀ (version : Int), 6 ≤ version → ∀ (ac : Bool),
    2 ≤ wcfg.stack →
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((125 + f) :: (atomBytes (pairItems kvs) ++ [48]))) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (s t u : Val) (bs bt bu : Nat), h.get a = .slice s t u →
    atomByte (some s) = some bs → atomByte (some t) = some bt → atomByte (some u) = some bu →
    ∀ (version : Int), 5 ≤ version → ∀ (ac : Bool), 2 ≤ wcfg.stack →
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((58 + f) :: [bs % 256, bt % 256, bu % 256]))

theorem writerMappings_proven : WriterMappings :=
  ⟨fun wcfg h a kvs hx hat version ac hst => dumps_dict_atoms wcfg h a kvs hx hat version ac hst,
   fun wcfg h a kvs hx hat version hv ac hst => dumps_frozendict_atoms wcfg h a kvs hx hat version hv ac hst,
   fun wcfg h a s t u bs bt bu hx h1 h2 h3 version hv ac hst =>
     dumps_slice_atoms wcfg h a s t u bs bt bu hx h1 h2 h3 version hv ac hst⟩

end PyLean.Pickle.Marshal
