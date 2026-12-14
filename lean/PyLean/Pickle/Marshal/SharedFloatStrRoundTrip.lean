import PyLean.Pickle.Marshal.SharedBytesRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem float_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (hv : 1 < version) (x : Binary64.F64)
    (hg : h.get a = .float x) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (231 :: leBytes8 x) := by
  rw [wComplexObject]
  simp only [hg, hv, ite_true]
  exact ((wByte_writes (103 + 128)).seq (wFloatBin_writes x)).congr (by simp)

theorem float_R (cfg : Cfg) (x : Binary64.F64) (f depth : Nat) (hd : depth + 1 ≤ maxDepth)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (231 :: leBytes8 x) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (231 :: leBytes8 x).length, heap := st.heap ++ [.float x], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_binfloat cfg f depth hd 231 true (Or.inr ⟨rfl, rfl⟩) x st rest (by simpa using hs)
  have l8 : (leBytes8 x).length = 8 := rfl
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc, l8] using this

/-- **Sharing of floats.** As `SharedBytesRoundTrip` for float objects (written as `g` with `FLAG_REF` and the eight bytes of the double; a
reference table exists from version 3). -/
def SharedFloatsRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (xs : Nat → Binary64.F64) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .float (xs a) ∧ wcfg.unique (.ref a) = false) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 231 :: leBytes8 (xs a)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 231 :: leBytes8 (xs a)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.float (xs a)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.float (xs a)) (finalP as []))[m]? = some (Obj.float (xs a)))

theorem sharedFloatsRoundTrip_proven : SharedFloatsRoundTrip := by
  intro wcfg cfg h version ac xs as hv h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (231 :: leBytes8 (xs a)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.float (xs a)) as).1, (sharing_preservedG (fun a => Obj.float (xs a)) as).2⟩
  · refine sharedG_writes wcfg h version ac (by omega) (fun a => 231 :: leBytes8 (xs a)) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hu⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    exact float_W wcfg h version ac a _ _ _ (by omega) (xs a) hg
  · refine sharedG_reads cfg (fun a => 231 :: leBytes8 (xs a)) (fun a => Obj.float (xs a)) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs _
    exact float_R cfg (xs a) f 1 (by simp [maxDepth]) st rest hs

/-- **Sharing of strings that are not interned.** As `SharedInternedStrRoundTrip` for ASCII strings of fewer than 256
characters that are not interned, are not one of the cached singletons, and have reference counts above one: `z` with
`FLAG_REF` (250) at the first visit and `TYPE_REF` afterwards. -/
def SharedStrRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (ss : Nat → List Nat) (as : List Nat), 4 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .str (ss a) false ∧ wcfg.unique (.ref a) = false ∧ isAscii (ss a) = true ∧ (ss a).length < 256 ∧
      cachedStr (ss a) = false) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 250 :: ((ss a).length :: ss a)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 250 :: ((ss a).length :: ss a)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.str (ss a) false) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.str (ss a) false) (finalP as []))[m]? = some (Obj.str (ss a) false))

theorem strN_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (hv4 : 4 ≤ version) (s : List Nat)
    (hg : h.get a = .str s false) (ha : isAscii s = true) (hl : s.length < 256) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (250 :: (s.length :: s)) := by
  have hb := isAscii_lt s ha
  have ha' : version ≥ 4 ∧ isAscii s = true := ⟨by omega, ha⟩
  rw [wComplexObject]
  simp only [hg]
  simp only [ha', hl, and_self, Bool.and_true, decide_true, if_true, if_false, Bool.false_eq_true]
  have := ((wByte_writes (122 + 128)).seq (wShortPString_writes s hb))
  refine Writes.congr this ?_
  simp [Nat.mod_eq_of_lt hl]

theorem strN_R (cfg : Cfg) (s : List Nat) (hl : s.length < 256) (hc : cachedStr s = false) (f depth : Nat) (hd : depth + 1 ≤ maxDepth)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (250 :: (s.length :: s)) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (250 :: (s.length :: s)).length, heap := st.heap ++ [.str s false], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_ascii cfg f depth hd 250 true false (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)) s hl st rest (by simpa using hs)
  rw [strObj_false s hc] at this
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using this

theorem sharedStrRoundTrip_proven : SharedStrRoundTrip := by
  intro wcfg cfg h version ac ss as hv4 h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (250 :: ((ss a).length :: ss a)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.str (ss a) false) as).1, (sharing_preservedG (fun a => Obj.str (ss a) false) as).2⟩
  · refine sharedG_writes wcfg h version ac (by omega) (fun a => 250 :: ((ss a).length :: ss a)) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hu, hasc, hlen, hc⟩ := hall a ha
    refine ⟨by simp [hu, isInternedStr, hg], by simp [marksIncomplete, hg], ?_⟩
    exact strN_W wcfg h version ac a _ _ _ hv4 (ss a) hg hasc hlen
  · refine sharedG_reads cfg (fun a => 250 :: ((ss a).length :: ss a)) (fun a => Obj.str (ss a) false) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs _
    obtain ⟨hg, hu, hasc, hlen, hc⟩ := hall a ha
    exact strN_R cfg (ss a) hlen hc f 1 (by simp [maxDepth]) st rest hs

end PyLean.Pickle.Marshal
