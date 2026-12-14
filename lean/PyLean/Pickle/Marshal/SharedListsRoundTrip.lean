import PyLean.Pickle.Marshal.SharedComplexUnicodeRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem encG_item_le (lb : Nat → List Nat) : ∀ (as P : List Nat) (a : Nat), a ∈ as → a ∉ P →
    (lb a).length ≤ (encG lb as P).length := by
  intro as
  induction as with
  | nil => intro P a h; simp at h
  | cons b r ih =>
    intro P a ha hP
    by_cases hb : b ∈ P
    · have hab : a ≠ b := fun e => hP (e ▸ hb)
      have ha' : a ∈ r := by simpa [hab] using ha
      have := ih P a ha' hP
      simp [encG, hb, longLE]
      omega
    · simp only [encG, hb, if_false, List.length_append]
      by_cases hab : a = b
      · subst hab; omega
      · have ha' : a ∈ r := by simpa [hab] using ha
        have := ih (P ++ [b]) a ha' (by simp [hP, hab])
        omega

theorem list_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (vs : List Val)
    (hg : h.get a = .list (vs.map some)) (hat : ∀ v ∈ vs, AtomB v) (hn : (vs.length : Int) ≤ size32Max)
    (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (fuel + 2) d c false (.ref a) 128) (219 :: (longLE vs.length ++ vs.map aByte)) := by
  have hat2 : ∀ x ∈ vs.map some, (atomByte x).isSome := by
    intro x hx
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b, hb, _⟩ := hat v hv
    simp [hb]
  have := wList_shared_writes wcfg h version ac a (vs.map some) hg hat2 (by simpa using hn) fuel d c hd hc
  rw [List.length_map, atomBytes_some vs (fun v hv => by obtain ⟨b, hb, _⟩ := hat v hv; simp [hb])] at this
  exact this

theorem list_R (cfg : Cfg) (vs : List Val) (hat : ∀ v ∈ vs, AtomB v) (h3 : vs.length ≤ cfg.maxSlots)
    (hl : (vs.length : Int) ≤ size32Max) (f : Nat) (hf : vs.length + 3 ≤ f)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (219 :: (longLE vs.length ++ vs.map aByte)) ++ rest) :
    (rObject cfg (f + 1) 1).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (219 :: (longLE vs.length ++ vs.map aByte)).length, heap := st.heap ++ [.list (vs.map some)], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_list cfg f 1 (by simp [maxDepth]) 219 true (Or.inr ⟨rfl, rfl⟩) vs hat h3 hl hf st rest (by simpa using hs)
  have l4 : (longLE (vs.length : Int)).length = 4 := rfl
  simp only [if_true] at this
  simpa [l4, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using this

/-- **Sharing of lists of atoms.** As `SharedBytesRoundTrip` for lists of atoms (`[` with `FLAG_REF`, the count and the
atoms' bytes at the first visit): a list of references to lists of atoms, each with a reference count above one, any
repetition pattern, written at version 3 or later with room for three C frames. -/
def SharedListsRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (vss : Nat → List Val) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .list ((vss a).map some) ∧ wcfg.unique (.ref a) = false ∧ (∀ v ∈ vss a, AtomB v) ∧
      (vss a).length ≤ cfg.maxSlots ∧ ((vss a).length : Int) ≤ size32Max) →
    wcfg.unique (.ref 0) = true → 3 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.list ((vss a).map some)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.list ((vss a).map some)) (finalP as []))[m]? = some (Obj.list ((vss a).map some)))

theorem sharedListsRoundTrip_proven : SharedListsRoundTrip := by
  intro wcfg cfg h version ac vss as hv h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (219 :: (longLE (vss a).length ++ (vss a).map aByte)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.list ((vss a).map some)) as).1, (sharing_preservedG (fun a => Obj.list ((vss a).map some)) as).2⟩
  · refine sharedG_writes wcfg h version ac hv (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) as h0 ?_ hu0 (by omega) hn
    intro a ha
    obtain ⟨hg, hu, hat, h3, hl⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    exact list_W wcfg h version ac a (3 * wcfg.stack + 1) _ _ (vss a) hg hat hl (by simp [maxDepth]) (by omega)
  · refine sharedG_reads cfg (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) (fun a => Obj.list ((vss a).map some)) ((encG (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) as []).length + 3) as (by omega) hpos ?_ hn hm
    intro a ha f hf st rest hs _
    obtain ⟨hg, hu, hat, h3, hl⟩ := hall a ha
    have hle := encG_item_le (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) as [] a ha (by simp)
    have hl5 : (219 :: (longLE (vss a).length ++ (vss a).map aByte)).length = 5 + (vss a).length := by
      have l4 : (longLE ((vss a).length : Int)).length = 4 := rfl
      simp [l4]; omega
    have hle' : 5 + (vss a).length ≤ (encG (fun a => 219 :: (longLE (vss a).length ++ (vss a).map aByte)) as []).length := by
      rw [← hl5]; exact hle
    exact list_R cfg (vss a) hat h3 hl f (by omega) st rest hs

end PyLean.Pickle.Marshal
