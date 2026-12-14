import PyLean.Pickle.Marshal.SharedLongStrRoundTrip
import PyLean.Pickle.Marshal.SharedFrozensetRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem fset_R (cfg : Cfg) (ys : List Val) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hne : ys ≠ [])
    (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (f : Nat) (hf : ys.length + 1 ≤ f)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (190 :: (longLE ys.length ++ ys.map aByte)) ++ rest)
    (hr : st.refs.length < 0x7ffffffe) :
    (rObject cfg (f + 1) 1).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (190 :: (longLE ys.length ++ ys.map aByte)).length, heap := st.heap ++ [.frozenset ys], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_frozenset cfg f 1 (by simp [maxDepth]) 190 true (Or.inr ⟨rfl, rfl⟩) ys hs1 he1 hne hat hnd hl hf st rest hr (by simpa using hs)
  have l4 : (longLE (ys.length : Int)).length = 4 := rfl
  simp only [if_true] at this
  simpa [l4, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using this

/-- **Sharing of frozensets of atoms.** As `SharedSetsRoundTrip` for non-empty frozensets (`>` with `FLAG_REF`, 190). -/
def SharedFrozensetsRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (yss : Nat → List Val) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .frozenset (yss a) ∧ wcfg.unique (.ref a) = false ∧ yss a ≠ [] ∧ (∀ y ∈ yss a, AtomB y) ∧
      ((yss a).map aByte).Pairwise (· < ·) ∧ ((yss a).length : Int) ≤ size32Max) →
    (∀ x v, wcfg.audit x v = .pass) →
    wcfg.unique (.ref 0) = true → 3 ≤ wcfg.stack → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
    as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.frozenset (yss a)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.frozenset (yss a)) (finalP as []))[m]? = some (Obj.frozenset (yss a)))

theorem sharedFrozensetsRoundTrip_proven : SharedFrozensetsRoundTrip := by
  intro wcfg cfg h version ac yss as hv h0 hall hau hu0 hst hs1 he1 hn hm
  have hpos : ∀ a, 1 ≤ (190 :: (longLE (yss a).length ++ (yss a).map aByte)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.frozenset (yss a)) as).1, (sharing_preservedG (fun a => Obj.frozenset (yss a)) as).2⟩
  · refine sharedG_writes wcfg h version ac hv (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) as h0 ?_ hu0 (by omega) hn
    intro a ha
    obtain ⟨hg, hu, hne, hat, hsort, hl⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    have := fset_node_writes_flag wcfg h version ac a (yss a) hg hat hau hl hsort (3 * wcfg.stack - 1) (0 + 1 + 1) (0 + 1 + 1) (by simp [maxDepth]) (by omega)
    rwa [show 3 * wcfg.stack - 1 + 3 + 1 = 3 * wcfg.stack + 2 + 1 by omega] at this
  · refine sharedG_reads cfg (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) (fun a => Obj.frozenset (yss a)) ((encG (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) as []).length + 1) as (by omega) hpos ?_ hn hm
    intro a ha f hf st rest hs hr
    obtain ⟨hg, hu, hne, hat, hsort, hl⟩ := hall a ha
    have hnd : (yss a).Nodup :=
      List.Pairwise.of_map aByte (fun x y (h : aByte x < aByte y) heq => by subst heq; exact absurd h (Nat.lt_irrefl _)) hsort
    have hle := encG_item_le (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) as [] a ha (by simp)
    have hl5 : (190 :: (longLE (yss a).length ++ (yss a).map aByte)).length = 5 + (yss a).length := by
      have l4 : (longLE ((yss a).length : Int)).length = 4 := rfl
      simp [l4]; omega
    have hle' : 5 + (yss a).length ≤ (encG (fun a => 190 :: (longLE (yss a).length ++ (yss a).map aByte)) as []).length := by
      rw [← hl5]; exact hle
    exact fset_R cfg (yss a) hs1 he1 hne hat hnd hl f (by omega) st rest hs hr

end PyLean.Pickle.Marshal
