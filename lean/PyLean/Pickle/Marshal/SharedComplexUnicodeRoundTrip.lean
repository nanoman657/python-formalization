import PyLean.Pickle.Marshal.SharedFloatStrRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem complex_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (hv : 1 < version) (re im : Binary64.F64)
    (hg : h.get a = .complex re im) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (249 :: (leBytes8 re ++ leBytes8 im)) := by
  rw [wComplexObject]
  simp only [hg, hv, ite_true]
  exact ((wByte_writes (121 + 128)).seq ((wString_writes _ (leBytes8_lt re)).seq (wString_writes _ (leBytes8_lt im)))).congr (by simp)

theorem complex_R (cfg : Cfg) (re im : Binary64.F64) (f depth : Nat) (hd : depth + 1 ≤ maxDepth)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (249 :: (leBytes8 re ++ leBytes8 im)) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (249 :: (leBytes8 re ++ leBytes8 im)).length, heap := st.heap ++ [.complex re im], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_complex cfg f depth hd 249 true (Or.inr ⟨rfl, rfl⟩) re im st rest (by simpa using hs)
  have l8 : (leBytes8 re).length = 8 := rfl
  have l8' : (leBytes8 im).length = 8 := rfl
  simpa [l8, l8'] using this

/-- **Sharing of complex numbers.** As `SharedFloatsRoundTrip` for complex objects (`y` with `FLAG_REF`, 249, and the
sixteen bytes of the two doubles). -/
def SharedComplexRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (res ims : Nat → Binary64.F64) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .complex (res a) (ims a) ∧ wcfg.unique (.ref a) = false) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 249 :: (leBytes8 (res a) ++ leBytes8 (ims a))) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 249 :: (leBytes8 (res a) ++ leBytes8 (ims a))) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.complex (res a) (ims a)) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.complex (res a) (ims a)) (finalP as []))[m]? = some (Obj.complex (res a) (ims a)))

theorem sharedComplexRoundTrip_proven : SharedComplexRoundTrip := by
  intro wcfg cfg h version ac res ims as hv h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (249 :: (leBytes8 (res a) ++ leBytes8 (ims a))).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.complex (res a) (ims a)) as).1, (sharing_preservedG (fun a => Obj.complex (res a) (ims a)) as).2⟩
  · refine sharedG_writes wcfg h version ac (by omega) (fun a => 249 :: (leBytes8 (res a) ++ leBytes8 (ims a))) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hu⟩ := hall a ha
    refine ⟨by simp [hu], by simp [marksIncomplete, hg], ?_⟩
    exact complex_W wcfg h version ac a _ _ _ (by omega) (res a) (ims a) hg
  · refine sharedG_reads cfg (fun a => 249 :: (leBytes8 (res a) ++ leBytes8 (ims a))) (fun a => Obj.complex (res a) (ims a)) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs _
    exact complex_R cfg (res a) (ims a) f 1 (by simp [maxDepth]) st rest hs

theorem uni_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (s : List Nat)
    (hg : h.get a = .str s false) (hna : ¬ (version ≥ 4 ∧ isAscii s = true)) (hs : ∀ x ∈ s, x ≤ 0x10FFFF)
    (hu : ((utf8Bytes s).length : Int) ≤ size32Max) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (245 :: (longLE (utf8Bytes s).length ++ utf8Bytes s)) := by
  have hb := utf8Bytes_lt s hs
  rw [wComplexObject]
  simp only [hg]
  simp [hna]
  exact ((wByte_writes (117 + 128)).seq (wPString_writes _ hb hu)).congr (by simp)

theorem uni_R (cfg : Cfg) (s : List Nat) (hs : ∀ x ∈ s, x ≤ 0x10FFFF) (hu : ((utf8Bytes s).length : Int) ≤ size32Max)
    (hc : cachedStr s = false) (f depth : Nat) (hd : depth + 1 ≤ maxDepth)
    (st : RSt) (rest : List Nat) (hst : st.data.drop st.pos = (245 :: (longLE (utf8Bytes s).length ++ utf8Bytes s)) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (245 :: (longLE (utf8Bytes s).length ++ utf8Bytes s)).length, heap := st.heap ++ [.str s false], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_unicode cfg f depth hd 245 true false (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)) s hs hu st rest (by simpa using hst)
  rw [strObj_false s hc] at this
  have l4 : (longLE ((utf8Bytes s).length : Int)).length = 4 := rfl
  have e : (245 :: (longLE ((utf8Bytes s).length : Int) ++ utf8Bytes s)).length = 5 + (utf8Bytes s).length := by
    simp [l4]; omega
  rw [e]
  simpa [Nat.add_assoc] using this

/-- **Sharing of unicode strings.** As `SharedStrRoundTrip` for strings written as `u` with `FLAG_REF` (245) and a
32-bit byte count: every string at version 3, a non-ASCII string from version 4 (any code point up to U+10FFFF, lone
surrogates included), not interned and not a cached singleton. -/
def SharedUnicodeRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (ss : Nat → List Nat) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .str (ss a) false ∧ wcfg.unique (.ref a) = false ∧ ¬ (version ≥ 4 ∧ isAscii (ss a) = true) ∧
      (∀ x ∈ ss a, x ≤ 0x10FFFF) ∧ ((utf8Bytes (ss a)).length : Int) ≤ size32Max ∧ cachedStr (ss a) = false) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 245 :: (longLE (utf8Bytes (ss a)).length ++ utf8Bytes (ss a))) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 245 :: (longLE (utf8Bytes (ss a)).length ++ utf8Bytes (ss a))) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.str (ss a) false) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.str (ss a) false) (finalP as []))[m]? = some (Obj.str (ss a) false))

theorem sharedUnicodeRoundTrip_proven : SharedUnicodeRoundTrip := by
  intro wcfg cfg h version ac ss as hv h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (245 :: (longLE (utf8Bytes (ss a)).length ++ utf8Bytes (ss a))).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.str (ss a) false) as).1, (sharing_preservedG (fun a => Obj.str (ss a) false) as).2⟩
  · refine sharedG_writes wcfg h version ac hv (fun a => 245 :: (longLE (utf8Bytes (ss a)).length ++ utf8Bytes (ss a))) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hu, hna, hs, hl, hc⟩ := hall a ha
    refine ⟨by simp [hu, isInternedStr, hg], by simp [marksIncomplete, hg], ?_⟩
    exact uni_W wcfg h version ac a _ _ _ (ss a) hg hna hs hl
  · refine sharedG_reads cfg (fun a => 245 :: (longLE (utf8Bytes (ss a)).length ++ utf8Bytes (ss a))) (fun a => Obj.str (ss a) false) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs' _
    obtain ⟨hg, hu, hna, hs, hl, hc⟩ := hall a ha
    exact uni_R cfg (ss a) hs hl hc f 1 (by simp [maxDepth]) st rest hs'

end PyLean.Pickle.Marshal
