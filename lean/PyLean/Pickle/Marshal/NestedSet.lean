import PyLean.Pickle.Marshal.NestedReader
import PyLean.Pickle.Marshal.ReaderSets
import PyLean.Pickle.Marshal.SetOrder
import PyLean.Pickle.Marshal.ReaderStr

/-!
# Sets of atoms as nodes of nested trees

A set whose elements are atoms stored in the order the writer writes them (ascending bytes, which also makes them
distinct): `set_node_writes` walks the writer's key-sorting pass (`sortKeys` is the identity on such a list,
`sortKeys_id`) and the dump of each element, and `setSpec` is the reader specification (`rObject_set`).
-/
namespace PyLean.Pickle.Marshal
open PyLean

theorem keysOf_pairwise (xs : List Val) (i : Nat) (hs : (xs.map aByte).Pairwise (· < ·)) :
    (keysOf xs i).Pairwise (fun a b => keyLt a b = true) := by
  induction xs generalizing i with
  | nil => simp [keysOf]
  | cons x xs ih =>
    rw [List.map_cons, List.pairwise_cons] at hs
    simp only [keysOf, List.pairwise_cons]
    refine ⟨?_, ih (i + 1) hs.2⟩
    intro t ht
    have h1 := keysOf_fst xs (i + 1) t ht
    have h2 : t.2.2 ∈ xs := by
      have := keysOf_map xs (i + 1)
      rw [← this]; exact List.mem_map.mpr ⟨t, ht, rfl⟩
    have h3 : aByte x < aByte t.2.2 := hs.1 _ (List.mem_map.mpr ⟨_, h2, rfl⟩)
    simp [keyLt, h1, bytesLt, h3]

theorem sortKeys_id : ∀ (l : List Key), l.Pairwise (fun a b => keyLt a b = true) → sortKeys l = l
  | [], _ => rfl
  | x :: l, h => by
    rw [List.pairwise_cons] at h
    have ih := sortKeys_id l h.2
    unfold sortKeys at ih ⊢
    simp only [List.foldr_cons, ih]
    cases l with
    | nil => rfl
    | cons y ys =>
      have := h.1 y (by simp)
      simp [sortKeys.insertKey, this]

theorem writeString_atom' (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (f cstack : Nat) (x : Val) (b : Nat)
    (hb : atomByte (some x) = some b) (hc : cstack + 1 ≤ cfg.stack) :
    writeString cfg h version ac (f + 2) cstack x = .ok (some [b % 256]) := by
  have hw := wObject_atom_writes cfg h version ac f 0 cstack (by simp [maxDepth]) hc true (some x) b hb
  rw [show f + 2 = (f + 1) + 1 from rfl, writeString]
  show (match (wObject cfg h version ac (f + 1) 0 cstack true (some x)).run
      { table := if version ≥ 3 then some [] else none } with
    | Except.ok (_, s) => Except.ok (some s.out)
    | Except.error (WErr.py e) => Except.error (WErr.py e)
    | Except.error _ => Except.ok none) = _
  rw [hw]
  rfl

theorem set_node_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (xs : List Val)
    (hg : h.get a = .set xs) (hat : ∀ x ∈ xs, AtomB x) (hau : ∀ x v, wcfg.audit x v = .pass)
    (hn : (xs.length : Int) ≤ size32Max) (hsort : (xs.map aByte).Pairwise (· < ·)) (g depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesOut (wComplexObject wcfg h version ac (g + 3 + 1) depth cstack false (.ref a) 0)
      (60 :: (longLE xs.length ++ xs.map aByte)) := by
  have hat' : ∀ x ∈ xs, (atomByte (some x)).isSome := fun x hx => by
    obtain ⟨b, hb, _⟩ := hat x hx; simp [hb]
  have hsortid : (sortKeys (keysOf xs 0)) = keysOf xs 0 := sortKeys_id _ (keysOf_pairwise xs 0 hsort)
  have hkb : (keysOf xs 0).map keyByte = xs.map aByte := by
    have := (sortedElems xs).2
    rw [hsortid] at this
    rw [this, keysOf_map]
  rw [wComplexObject]
  simp only [hg]
  refine WritesOut.congr (b := [(60 + 0) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte))
    ((Writes.out (wByte_writes (60 + 0))).seq
    ((Writes.out (wSize_writes xs.length hn)).seq (b₂ := (sortKeys (keysOf xs 0)).map keyByte) ?_)) ?_
  · intro s
    rw [setEntries_pass _ _ xs (fun x hx => hau x version), StateT.run_bind, forIn_ok_of_step_lt xs _
      (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
      (fun _ _ => rfl) ([], 0, false) (by simp) s]
    · rw [foldl_keys]
      simp only [List.nil_append, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
      have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
        intro ks; induction ks <;> simp [*]
      have hM : ∀ t ∈ sortKeys (keysOf xs 0),
          Writes (wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2)) [keyByte t] := by
        intro t ht
        have hk := keysOf_prop xs 0 hat' t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop xs 0 hat' u hu).1)).1.mem_iff.mp ht)
        obtain ⟨_, b, hb, ht1⟩ := hk
        have := wObject_atom_writes wcfg h version ac (g + 2) depth cstack hd hc true (some t.2.2) b hb
        have hkb' : keyByte t = b % 256 := by simp [keyByte, ht1]
        rw [hkb']; exact this
      have hw := forIn_writes (sortKeys (keysOf xs 0))
        (fun t => wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2))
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
      obtain ⟨b, hbx, _⟩ := hat x hxs
      simp only [hne, Bool.false_eq_true, ↓reduceIte, hau x version, liftExcept]
      rw [writeString_atom' wcfg h version ac (g + 1) cstack x b hbx hc]
      simp [aByte, hbx]
      rfl
  · rw [hsortid, hkb]; simp

def setSpec (xs : List Val) : RSpec :=
  ⟨60 :: (longLE xs.length ++ xs.map aByte), fun _ => [.set xs], fun b => .ref b, xs.length + 1, 2⟩

theorem setSpec_ok (cfg : Cfg) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (xs : List Val)
    (hat : ∀ x ∈ xs, AtomB x) (hsort : (xs.map aByte).Pairwise (· < ·)) (hn : (xs.length : Int) ≤ size32Max) :
    (setSpec xs).ok cfg := by
  intro depth fuel s rest hd hf hs _
  have hnd : xs.Nodup := by
    exact List.Pairwise.of_map aByte (fun a b (h : aByte a < aByte b) heq => by subst heq; exact absurd h (Nat.lt_irrefl _)) hsort
  have := rObject_set cfg fuel depth (by simpa [setSpec] using hd) 60 false (Or.inl ⟨rfl, rfl⟩) xs hs1 he1 hat hnd hn
    (by simpa [setSpec] using hf) s rest (by simpa [setSpec] using hs)
  have e : (setSpec xs).ser.length = 5 + xs.length := by
    have l4 : (longLE (xs.length : Int)).length = 4 := rfl
    simp [setSpec, l4]; omega
  rw [e]
  simpa [setSpec, Nat.add_assoc] using this

theorem fset_node_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (xs : List Val)
    (hg : h.get a = .frozenset xs) (hat : ∀ x ∈ xs, AtomB x) (hau : ∀ x v, wcfg.audit x v = .pass)
    (hn : (xs.length : Int) ≤ size32Max) (hsort : (xs.map aByte).Pairwise (· < ·)) (g depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesOut (wComplexObject wcfg h version ac (g + 3 + 1) depth cstack false (.ref a) 0)
      (62 :: (longLE xs.length ++ xs.map aByte)) := by
  have hat' : ∀ x ∈ xs, (atomByte (some x)).isSome := fun x hx => by
    obtain ⟨b, hb, _⟩ := hat x hx; simp [hb]
  have hsortid : (sortKeys (keysOf xs 0)) = keysOf xs 0 := sortKeys_id _ (keysOf_pairwise xs 0 hsort)
  have hkb : (keysOf xs 0).map keyByte = xs.map aByte := by
    have := (sortedElems xs).2
    rw [hsortid] at this
    rw [this, keysOf_map]
  rw [wComplexObject]
  simp only [hg]
  refine WritesOut.congr (b := [(62 + 0) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte))
    ((Writes.out (wByte_writes (62 + 0))).seq
    ((Writes.out (wSize_writes xs.length hn)).seq (b₂ := (sortKeys (keysOf xs 0)).map keyByte) ?_)) ?_
  · intro s
    rw [setEntries_pass _ _ xs (fun x hx => hau x version), StateT.run_bind, forIn_ok_of_step_lt xs _
      (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
      (fun _ _ => rfl) ([], 0, false) (by simp) s]
    · rw [foldl_keys]
      simp only [List.nil_append, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
      have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
        intro ks; induction ks <;> simp [*]
      have hM : ∀ t ∈ sortKeys (keysOf xs 0),
          Writes (wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2)) [keyByte t] := by
        intro t ht
        have hk := keysOf_prop xs 0 hat' t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop xs 0 hat' u hu).1)).1.mem_iff.mp ht)
        obtain ⟨_, b, hb, ht1⟩ := hk
        have := wObject_atom_writes wcfg h version ac (g + 2) depth cstack hd hc true (some t.2.2) b hb
        have hkb' : keyByte t = b % 256 := by simp [keyByte, ht1]
        rw [hkb']; exact this
      have hw := forIn_writes (sortKeys (keysOf xs 0))
        (fun t => wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2))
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
      obtain ⟨b, hbx, _⟩ := hat x hxs
      simp only [hne, Bool.false_eq_true, ↓reduceIte, hau x version, liftExcept]
      rw [writeString_atom' wcfg h version ac (g + 1) cstack x b hbx hc]
      simp [aByte, hbx]
      rfl
  · rw [hsortid, hkb]; simp

def fsetSpec (xs : List Val) : RSpec :=
  ⟨62 :: (longLE xs.length ++ xs.map aByte), fun _ => [.frozenset xs], fun b => .ref b, xs.length + 1, 2⟩

theorem fsetSpec_ok (cfg : Cfg) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (xs : List Val) (hne : xs ≠ [])
    (hat : ∀ x ∈ xs, AtomB x) (hsort : (xs.map aByte).Pairwise (· < ·)) (hn : (xs.length : Int) ≤ size32Max) :
    (fsetSpec xs).ok cfg := by
  intro depth fuel s rest hd hf hs hR
  have hnd : xs.Nodup := by
    exact List.Pairwise.of_map aByte (fun a b (h : aByte a < aByte b) heq => by subst heq; exact absurd h (Nat.lt_irrefl _)) hsort
  have := rObject_frozenset cfg fuel depth (by simpa [fsetSpec] using hd) 62 false (Or.inl ⟨rfl, rfl⟩) xs hs1 he1 hne hat hnd hn
    (by simpa [fsetSpec] using hf) s rest hR (by simpa [fsetSpec] using hs)
  have e : (fsetSpec xs).ser.length = 5 + xs.length := by
    have l4 : (longLE (xs.length : Int)).length = 4 := rfl
    simp [fsetSpec, l4]; omega
  rw [e]
  simpa [fsetSpec, Nat.add_assoc] using this

end PyLean.Pickle.Marshal
