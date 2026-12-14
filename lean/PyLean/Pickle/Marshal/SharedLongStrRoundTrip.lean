import PyLean.Pickle.Marshal.SharedContainersRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem strL_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (hv4 : 4 ≤ version) (s : List Nat)
    (hg : h.get a = .str s false) (ha : isAscii s = true) (hl : ¬ s.length < 256) (hl2 : (s.length : Int) ≤ size32Max) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (225 :: (longLE s.length ++ s)) := by
  have hb := isAscii_lt s ha
  have ha' : version ≥ 4 ∧ isAscii s = true := ⟨by omega, ha⟩
  rw [wComplexObject]
  simp only [hg]
  simp only [ha', hl, and_self, Bool.and_true, decide_true, if_true, if_false, Bool.false_eq_true, decide_false]
  have := ((wByte_writes (97 + 128)).seq (wPString_writes s hb hl2))
  exact this.congr (by simp)

theorem strL_R (cfg : Cfg) (s : List Nat) (hl2 : (s.length : Int) ≤ size32Max) (hc : cachedStr s = false) (f depth : Nat)
    (hd : depth + 1 ≤ maxDepth) (st : RSt) (rest : List Nat)
    (hs : st.data.drop st.pos = (225 :: (longLE s.length ++ s)) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (225 :: (longLE s.length ++ s)).length, heap := st.heap ++ [.str s false], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_asciiLong cfg f depth hd 225 true false (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)) s hl2 st rest (by simpa using hs)
  rw [strObj_false s hc] at this
  have l4 : (longLE (s.length : Int)).length = 4 := rfl
  simp only [if_true] at this
  simpa [l4, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using this

/-- **Sharing of long ASCII strings.** As `SharedStrRoundTrip` for ASCII strings of 256 characters or more (`a` with
`FLAG_REF`, 225, a 32-bit length and the characters). -/
def SharedLongStrRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (ss : Nat → List Nat) (as : List Nat), 4 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .str (ss a) false ∧ wcfg.unique (.ref a) = false ∧ isAscii (ss a) = true ∧ ¬ (ss a).length < 256 ∧
      ((ss a).length : Int) ≤ size32Max ∧ cachedStr (ss a) = false) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 225 :: (longLE (ss a).length ++ ss a)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 225 :: (longLE (ss a).length ++ ss a)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.str (ss a) false) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.str (ss a) false) (finalP as []))[m]? = some (Obj.str (ss a) false))

theorem sharedLongStrRoundTrip_proven : SharedLongStrRoundTrip := by
  intro wcfg cfg h version ac ss as hv4 h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (225 :: (longLE (ss a).length ++ ss a)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.str (ss a) false) as).1, (sharing_preservedG (fun a => Obj.str (ss a) false) as).2⟩
  · refine sharedG_writes wcfg h version ac (by omega) (fun a => 225 :: (longLE (ss a).length ++ ss a)) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hu, hasc, hlen, hl2, hc⟩ := hall a ha
    refine ⟨by simp [hu, isInternedStr, hg], by simp [marksIncomplete, hg], ?_⟩
    exact strL_W wcfg h version ac a _ _ _ hv4 (ss a) hg hasc hlen hl2
  · refine sharedG_reads cfg (fun a => 225 :: (longLE (ss a).length ++ ss a)) (fun a => Obj.str (ss a) false) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs _
    obtain ⟨hg, hu, hasc, hlen, hl2, hc⟩ := hall a ha
    exact strL_R cfg (ss a) hl2 hc f 1 (by simp [maxDepth]) st rest hs

end PyLean.Pickle.Marshal
