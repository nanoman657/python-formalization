import PyLean.Pickle.Marshal.SharedInternedStrRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem bytes_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (b : List Nat)
    (hg : h.get a = .bytes b) (hb : ∀ x ∈ b, x < 256) (hl : (b.length : Int) ≤ size32Max) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (243 :: (longLE b.length ++ b)) := by
  rw [wComplexObject]
  simp only [hg]
  have := (wByte_writes (115 + 128)).seq (wPString_writes b hb hl)
  exact this.congr (by simp)

theorem bytes_R (cfg : Cfg) (b : List Nat) (hl : (b.length : Int) ≤ size32Max) (f depth : Nat) (hd : depth + 1 ≤ maxDepth)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (243 :: (longLE b.length ++ b)) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (243 :: (longLE b.length ++ b)).length, heap := st.heap ++ [.bytes b], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_bytes cfg f depth hd true b hl st rest (by simpa using hs)
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc, longLE] using this

/-- **Sharing of bytes objects.** As `SharedInternedStrRoundTrip` for a list (not shared) of references to bytes
objects (any length within `SIZE32_MAX`) with reference counts above one: each is written as `s` with `FLAG_REF` (243)
at its first visit and `TYPE_REF` with the table index afterwards, and the loaded list's slots are the addresses of the
distinct bytes objects in order of first visit. -/
def SharedBytesRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (bs : Nat → List Nat) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .bytes (bs a) ∧ wcfg.unique (.ref a) = false ∧ (∀ x ∈ bs a, x < 256) ∧ ((bs a).length : Int) ≤ size32Max) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 243 :: (longLE (bs a).length ++ bs a)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 243 :: (longLE (bs a).length ++ bs a)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.bytes (bs a)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.bytes (bs a)) (finalP as []))[m]? = some (Obj.bytes (bs a)))

theorem sharedBytesRoundTrip_proven : SharedBytesRoundTrip := by
  intro wcfg cfg h version ac bs as hv h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (243 :: (longLE (bs a).length ++ bs a)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.bytes (bs a)) as).1, (sharing_preservedG (fun a => Obj.bytes (bs a)) as).2⟩
  · refine sharedG_writes wcfg h version ac hv (fun a => 243 :: (longLE (bs a).length ++ bs a)) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hu, hb, hl⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    exact bytes_W wcfg h version ac a _ _ _ (bs a) hg hb hl
  · refine sharedG_reads cfg (fun a => 243 :: (longLE (bs a).length ++ bs a)) (fun a => Obj.bytes (bs a)) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs _
    obtain ⟨hg, hu, hb, hl⟩ := hall a ha
    exact bytes_R cfg (bs a) hl f 1 (by simp [maxDepth]) st rest hs

end PyLean.Pickle.Marshal
