import PyLean.Pickle.Marshal.SharedListsRoundTrip
import PyLean.Pickle.Marshal.SharedShortTupleRoundTrip
import PyLean.Pickle.Marshal.SharedDictRoundTrip
import PyLean.Pickle.Marshal.SharedSetRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

/-! ### Shared tuples, dicts and sets of atoms in a list: further instances of the generic shared-item loops -/

theorem tup_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (vs : List Val)
    (hg : h.get a = .tuple (vs.map some)) (hat : ∀ v ∈ vs, AtomB v) (hshort : version ≥ 4 ∧ vs.length < 256)
    (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (fuel + 2) d c false (.ref a) 128) (169 :: (vs.length :: vs.map aByte)) := by
  have hat1 : ∀ v ∈ vs, (atomByte (some v)).isSome := fun v hv => by obtain ⟨b, hb, _⟩ := hat v hv; simp [hb]
  have hat2 : ∀ x ∈ vs.map some, (atomByte x).isSome := by
    intro x hx
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hx
    exact hat1 v hv
  have := wSTuple_shared_writes wcfg h version ac a (vs.map some) hg hat2 (by simp only [List.length_map, size32Max]; have := hshort.2; omega) (by simpa using hshort) fuel d c hd hc
  rw [List.length_map, atomBytes_some vs hat1, Nat.mod_eq_of_lt hshort.2] at this
  exact this

theorem tup_R (cfg : Cfg) (vs : List Val) (hat : ∀ v ∈ vs, AtomB v) (h1 : 1 ≤ vs.length) (h2 : vs.length < 256)
    (h3 : vs.length ≤ cfg.maxSlots) (f : Nat) (hf : vs.length + 4 ≤ f)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (169 :: (vs.length :: vs.map aByte)) ++ rest) :
    (rObject cfg (f + 1) 1).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (169 :: (vs.length :: vs.map aByte)).length, heap := st.heap ++ [.tuple (vs.map some)], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_smalltuple cfg f 1 (by simp [maxDepth]) 169 true (Or.inr ⟨rfl, rfl⟩) vs hat h1 h2 h3 hf st rest (by simpa using hs)
  simp only [if_true] at this
  simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using this

/-- **Sharing of tuples of atoms** (short form, version 4 or later). As `SharedListsRoundTrip` with `)` and `FLAG_REF`
(169), a one-byte count and the atoms; a tuple of 1 to 255 atoms. -/
def SharedTuplesRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (vss : Nat → List Val) (as : List Nat), 4 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .tuple ((vss a).map some) ∧ wcfg.unique (.ref a) = false ∧ (∀ v ∈ vss a, AtomB v) ∧
      1 ≤ (vss a).length ∧ (vss a).length < 256 ∧ (vss a).length ≤ cfg.maxSlots) →
    wcfg.unique (.ref 0) = true → 3 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.tuple ((vss a).map some)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.tuple ((vss a).map some)) (finalP as []))[m]? = some (Obj.tuple ((vss a).map some)))

theorem sharedTuplesRoundTrip_proven : SharedTuplesRoundTrip := by
  intro wcfg cfg h version ac vss as hv h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (169 :: ((vss a).length :: (vss a).map aByte)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.tuple ((vss a).map some)) as).1, (sharing_preservedG (fun a => Obj.tuple ((vss a).map some)) as).2⟩
  · refine sharedG_writes wcfg h version ac (by omega) (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) as h0 ?_ hu0 (by omega) hn
    intro a ha
    obtain ⟨hg, hu, hat, h1, h2, h3⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    exact tup_W wcfg h version ac a (3 * wcfg.stack + 1) _ _ (vss a) hg hat ⟨hv, h2⟩ (by simp [maxDepth]) (by omega)
  · refine sharedG_reads cfg (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) (fun a => Obj.tuple ((vss a).map some)) ((encG (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) as []).length + 4) as (by omega) hpos ?_ hn hm
    intro a ha f hf st rest hs _
    obtain ⟨hg, hu, hat, h1, h2, h3⟩ := hall a ha
    have hle := encG_item_le (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) as [] a ha (by simp)
    have hl2 : (169 :: ((vss a).length :: (vss a).map aByte)).length = 2 + (vss a).length := by simp; omega
    have hle' : 2 + (vss a).length ≤ (encG (fun a => 169 :: ((vss a).length :: (vss a).map aByte)) as []).length := by
      rw [← hl2]; exact hle
    exact tup_R cfg (vss a) hat h1 h2 h3 f (by omega) st rest hs

theorem dict_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (ps : List (Val × Val))
    (hg : h.get a = .dict ps) (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (fuel + 2) d c false (.ref a) 128) (251 :: (pairBytes ps ++ [48])) := by
  have hat' : ∀ x ∈ pairItems ps, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨p, hp, hxe⟩ : ∃ p ∈ ps, x = some p.1 ∨ x = some p.2 := by
      unfold pairItems at hx'
      obtain ⟨⟨k, v⟩, hp, hm⟩ := List.mem_flatMap.mp hx'
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      exact ⟨(k, v), hp, hm⟩
    obtain ⟨⟨b1, hb1, _⟩, ⟨b2, hb2, _⟩⟩ := hat p hp
    rcases hxe with rfl | rfl <;> simp [*]
  have := wDict_shared_writes wcfg h version ac a ps hg hat' fuel d c hd hc
  rw [atomBytes_pairItems ps hat] at this
  exact this

theorem dict_R (cfg : Cfg) (ps : List (Val × Val)) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hnd : (ps.map Prod.fst).Nodup) (f : Nat) (hf : ps.length + 2 ≤ f)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (251 :: (pairBytes ps ++ [48])) ++ rest) :
    (rObject cfg (f + 1) 1).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (251 :: (pairBytes ps ++ [48])).length, heap := st.heap ++ [.dict ps], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_dict cfg f 1 (by simp [maxDepth]) 251 true (Or.inr ⟨rfl, rfl⟩) ps hs1 he1 hat hnd hf st rest (by simpa using hs)
  have hl : (251 :: (pairBytes ps ++ [48])).length = 2 * ps.length + 2 := by simp [pairBytes_length]
  rw [hl]
  simpa [Nat.add_assoc] using this

/-- **Sharing of dicts of atoms.** As `SharedListsRoundTrip` with `{` and `FLAG_REF` (251), the pairs and the `NULL`
byte; dicts whose keys are distinct atoms and whose values are atoms. -/
def SharedDictsRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (pss : Nat → List (Val × Val)) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .dict (pss a) ∧ wcfg.unique (.ref a) = false ∧ (∀ p ∈ pss a, AtomB p.1 ∧ AtomB p.2) ∧
      ((pss a).map Prod.fst).Nodup) →
    wcfg.unique (.ref 0) = true → 3 ≤ wcfg.stack → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
    as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 251 :: (pairBytes (pss a) ++ [48])) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 251 :: (pairBytes (pss a) ++ [48])) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.dict (pss a)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.dict (pss a)) (finalP as []))[m]? = some (Obj.dict (pss a)))

theorem sharedDictsRoundTrip_proven : SharedDictsRoundTrip := by
  intro wcfg cfg h version ac pss as hv h0 hall hu0 hst hs1 he1 hn hm
  have hpos : ∀ a, 1 ≤ (251 :: (pairBytes (pss a) ++ [48])).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.dict (pss a)) as).1, (sharing_preservedG (fun a => Obj.dict (pss a)) as).2⟩
  · refine sharedG_writes wcfg h version ac hv (fun a => 251 :: (pairBytes (pss a) ++ [48])) as h0 ?_ hu0 (by omega) hn
    intro a ha
    obtain ⟨hg, hu, hat, hnd⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    exact dict_W wcfg h version ac a (3 * wcfg.stack + 1) _ _ (pss a) hg hat (by simp [maxDepth]) (by omega)
  · refine sharedG_reads cfg (fun a => 251 :: (pairBytes (pss a) ++ [48])) (fun a => Obj.dict (pss a)) ((encG (fun a => 251 :: (pairBytes (pss a) ++ [48])) as []).length + 2) as (by omega) hpos ?_ hn hm
    intro a ha f hf st rest hs _
    obtain ⟨hg, hu, hat, hnd⟩ := hall a ha
    have hle := encG_item_le (fun a => 251 :: (pairBytes (pss a) ++ [48])) as [] a ha (by simp)
    have hl2 : (251 :: (pairBytes (pss a) ++ [48])).length = 2 * (pss a).length + 2 := by simp [pairBytes_length]
    have hle' : 2 * (pss a).length + 2 ≤ (encG (fun a => 251 :: (pairBytes (pss a) ++ [48])) as []).length := by
      rw [← hl2]; exact hle
    exact dict_R cfg (pss a) hs1 he1 hat hnd f (by omega) st rest hs


theorem set_R (cfg : Cfg) (ys : List Val) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (f : Nat) (hf : ys.length + 1 ≤ f)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (188 :: (longLE ys.length ++ ys.map aByte)) ++ rest) :
    (rObject cfg (f + 1) 1).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (188 :: (longLE ys.length ++ ys.map aByte)).length, heap := st.heap ++ [.set ys], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_set cfg f 1 (by simp [maxDepth]) 188 true (Or.inr ⟨rfl, rfl⟩) ys hs1 he1 hat hnd hl hf st rest (by simpa using hs)
  have l4 : (longLE (ys.length : Int)).length = 4 := rfl
  simp only [if_true] at this
  simpa [l4, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using this

/-- **Sharing of sets of atoms.** As `SharedListsRoundTrip` with `<` and `FLAG_REF` (188), the count and the elements'
bytes in the order the writer writes them (ascending); sets whose audit hook passes every element. -/
def SharedSetsRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (yss : Nat → List Val) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .set (yss a) ∧ wcfg.unique (.ref a) = false ∧ (∀ y ∈ yss a, AtomB y) ∧
      ((yss a).map aByte).Pairwise (· < ·) ∧ ((yss a).length : Int) ≤ size32Max) →
    (∀ x v, wcfg.audit x v = .pass) →
    wcfg.unique (.ref 0) = true → 3 ≤ wcfg.stack → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
    as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.set (yss a)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.set (yss a)) (finalP as []))[m]? = some (Obj.set (yss a)))

theorem sharedSetsRoundTrip_proven : SharedSetsRoundTrip := by
  intro wcfg cfg h version ac yss as hv h0 hall hau hu0 hst hs1 he1 hn hm
  have hpos : ∀ a, 1 ≤ (188 :: (longLE (yss a).length ++ (yss a).map aByte)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.set (yss a)) as).1, (sharing_preservedG (fun a => Obj.set (yss a)) as).2⟩
  · refine sharedG_writes wcfg h version ac hv (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) as h0 ?_ hu0 (by omega) hn
    intro a ha
    obtain ⟨hg, hu, hat, hsort, hl⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    have := set_node_writes_flag wcfg h version ac a (yss a) hg hat hau hl hsort (3 * wcfg.stack - 1) (0 + 1 + 1) (0 + 1 + 1) (by simp [maxDepth]) (by omega)
    rwa [show 3 * wcfg.stack - 1 + 3 + 1 = 3 * wcfg.stack + 2 + 1 by omega] at this
  · refine sharedG_reads cfg (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) (fun a => Obj.set (yss a)) ((encG (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) as []).length + 1) as (by omega) hpos ?_ hn hm
    intro a ha f hf st rest hs _
    obtain ⟨hg, hu, hat, hsort, hl⟩ := hall a ha
    have hnd : (yss a).Nodup :=
      List.Pairwise.of_map aByte (fun x y (h : aByte x < aByte y) heq => by subst heq; exact absurd h (Nat.lt_irrefl _)) hsort
    have hle := encG_item_le (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) as [] a ha (by simp)
    have hl5 : (188 :: (longLE (yss a).length ++ (yss a).map aByte)).length = 5 + (yss a).length := by
      have l4 : (longLE ((yss a).length : Int)).length = 4 := rfl
      simp [l4]; omega
    have hle' : 5 + (yss a).length ≤ (encG (fun a => 188 :: (longLE (yss a).length ++ (yss a).map aByte)) as []).length := by
      rw [← hl5]; exact hle
    exact set_R cfg (yss a) hs1 he1 hat hnd hl f (by omega) st rest hs

end PyLean.Pickle.Marshal
