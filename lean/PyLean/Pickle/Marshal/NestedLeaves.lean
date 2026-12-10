import PyLean.Pickle.Marshal.NestedRoundTrip

/-!
# Leaves of nested trees: ints, bytes, floats and complex numbers

Each of these is one `r_object` call that reads one new heap object and one `w_complex_object` call with no
items, so it fits `LeafSpec`: the writer's bytes (with no `FLAG_REF`), the reader's specification, and the heap
object it adds.  The existing per-type statements give each of the two halves; this file puts them in the shape
`Rt` needs, so ints, bytes, floats and complex numbers can sit anywhere in a nested tuple or list.
-/

namespace PyLean.Pickle.Marshal
open PyLean

theorem intBytes_ne (x : Int) (flag : Nat) : 1 ≤ (intBytes x flag).length := by
  unfold intBytes
  split <;> simp

def intSpec (x : Int) : RSpec := ⟨intBytes x 0, fun _ => [.int x], fun b => .ref b, 0, 1⟩

theorem intLeaf (cfg : Cfg) (version : Int) (x : Int) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    LeafSpec cfg version (.int x) (intSpec x) where
  W := fun wcfg h ac fuel depth cstack a hg =>
    (wComplexObject_int wcfg h a x hg version ac fuel depth cstack false 0 (by omega) hl).out
  R := by
    intro depth fuel s rest hd _ hs _
    have := rObject_int cfg fuel depth (by simpa [intSpec] using hd) x false hl s rest (by simpa [intSpec] using hs)
    simpa [intSpec] using this
  wf := by
    have := intBytes_ne x 0
    simp only [RSpec.wf, intSpec]; omega
  hgt := rfl
  lay := fun _ => rfl
  root := fun _ => rfl
  noint := rfl

def bytesSpec (b : List Nat) : RSpec :=
  ⟨115 :: (longLE b.length ++ b), fun _ => [.bytes b], fun base => .ref base, 0, 1⟩

theorem bytesLeaf (cfg : Cfg) (version : Int) (b : List Nat) (hb : ∀ c ∈ b, c < 256)
    (hl : (b.length : Int) ≤ size32Max) : LeafSpec cfg version (.bytes b) (bytesSpec b) where
  W := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg]
    exact ((Writes.out (wByte_writes (115 + 0))).seq (Writes.out (wPString_writes b hb hl))).congr (by simp [bytesSpec])
  R := by
    intro depth fuel s rest hd _ hs _
    have := rObject_bytes cfg fuel depth (by simpa [bytesSpec] using hd) false b hl s rest (by simpa [bytesSpec] using hs)
    have e : (bytesSpec b).ser.length = 5 + b.length := by
      have l4 : (longLE (b.length : Int)).length = 4 := rfl
      simp [bytesSpec, l4]; omega
    rw [e]
    simpa [bytesSpec, Nat.add_assoc] using this
  wf := by simp only [RSpec.wf, bytesSpec, List.length_cons]; omega
  hgt := rfl
  lay := fun _ => rfl
  root := fun _ => rfl
  noint := rfl

def floatSpec (x : Binary64.F64) : RSpec :=
  ⟨103 :: leBytes8 x, fun _ => [.float x], fun base => .ref base, 0, 1⟩

theorem floatLeaf (cfg : Cfg) (version : Int) (hv : 1 < version) (x : Binary64.F64) :
    LeafSpec cfg version (.float x) (floatSpec x) where
  W := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg, hv, ite_true]
    exact ((Writes.out (wByte_writes (103 + 0))).seq (Writes.out (wFloatBin_writes x))).congr (by simp [floatSpec])
  R := by
    intro depth fuel s rest hd _ hs _
    have := rObject_binfloat cfg fuel depth (by simpa [floatSpec] using hd) 103 false (Or.inl ⟨rfl, rfl⟩) x s rest
      (by simpa [floatSpec] using hs)
    have e : (floatSpec x).ser.length = 9 := by
      have l8 : (leBytes8 x).length = 8 := rfl
      simp [floatSpec, l8]
    rw [e]
    simpa [floatSpec] using this
  wf := by simp only [RSpec.wf, floatSpec, List.length_cons]; omega
  hgt := rfl
  lay := fun _ => rfl
  root := fun _ => rfl
  noint := rfl

def complexSpec (re im : Binary64.F64) : RSpec :=
  ⟨121 :: (leBytes8 re ++ leBytes8 im), fun _ => [.complex re im], fun base => .ref base, 0, 1⟩

theorem complexLeaf (cfg : Cfg) (version : Int) (hv : 1 < version) (re im : Binary64.F64) :
    LeafSpec cfg version (.complex re im) (complexSpec re im) where
  W := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg, hv, ite_true]
    exact ((Writes.out (wByte_writes (121 + 0))).seq
      ((Writes.out (wString_writes _ (leBytes8_lt re))).seq (Writes.out (wString_writes _ (leBytes8_lt im))))).congr
      (by simp [complexSpec])
  R := by
    intro depth fuel s rest hd _ hs _
    have := rObject_complex cfg fuel depth (by simpa [complexSpec] using hd) 121 false (Or.inl ⟨rfl, rfl⟩) re im s rest
      (by simpa [complexSpec, List.append_assoc] using hs)
    have e : (complexSpec re im).ser.length = 17 := by
      have l8 : (leBytes8 re).length = 8 := rfl
      have l8' : (leBytes8 im).length = 8 := rfl
      simp [complexSpec, l8, l8']
    rw [e]
    simpa [complexSpec] using this
  wf := by simp only [RSpec.wf, complexSpec, List.length_cons]; omega
  hgt := rfl
  lay := fun _ => rfl
  root := fun _ => rfl
  noint := rfl

theorem strObj_false (s : List Nat) (hc : cachedStr s = false) : strObj s false = .str s false := by
  simp [strObj, hc]

theorem strLeaf (cfg : Cfg) (version : Int) (s : List Nat) (hs : ∀ c ∈ s, c ≤ 0x10FFFF)
    (hl : (s.length : Int) ≤ size32Max) (hu : ((utf8Bytes s).length : Int) ≤ size32Max)
    (hc : cachedStr s = false) : LeafSpec cfg version (.str s false) (strSpec version s) where
  W := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg]
    change WritesOut _ (strCode version false s :: strPayload version s)
    unfold strCode strPayload
    by_cases ha : version ≥ 4 ∧ isAscii s = true
    · have hb := isAscii_lt s ha.2
      by_cases hlen : s.length < 256
      · have hm : s.length % 256 = s.length := Nat.mod_eq_of_lt hlen
        simp only [ha, hlen, and_self, Bool.and_true, decide_true, if_true, if_false, Bool.false_eq_true]
        exact (((Writes.out (wByte_writes _)).seq (Writes.out (wShortPString_writes s hb))).congr
          (by simp [List.cons.injEq, hm]))
      · simp only [ha, hlen, and_self, Bool.and_true, decide_true, if_true, if_false, Bool.false_eq_true]
        exact (((Writes.out (wByte_writes _)).seq (Writes.out (wPString_writes s hb hl))).congr
          (by simp [List.cons.injEq]))
    · have hb := utf8Bytes_lt s hs
      simp [ha]
      exact (((Writes.out (wByte_writes _)).seq (Writes.out (wPString_writes _ hb hu))).congr
        (by simp [List.cons.injEq]))
  R := by
    intro depth fuel st rest hd _ hst _
    have hobj := strObj_false s hc
    have hd1 : depth + 1 ≤ maxDepth := by simpa [strSpec] using hd
    by_cases ha : version ≥ 4 ∧ isAscii s = true
    · have hasc : ∀ c ∈ s, c < 128 := fun c hc' => by
        have := ha.2; simp only [isAscii, List.all_eq_true, decide_eq_true_eq] at this; exact this c hc'
      by_cases hlen : s.length < 256
      · have hcode : strCode version false s = 122 := by unfold strCode; simp [ha, hlen]
        have hpay : strPayload version s = s.length :: s := by unfold strPayload; simp [ha, hlen]
        have := rObject_ascii cfg fuel depth hd1 122 false false (Or.inl ⟨rfl, rfl, rfl⟩) s hlen st rest
          (by simpa [strSpec, hcode, hpay] using hst)
        rw [hobj] at this
        have e : (strSpec version s).ser.length = 2 + s.length := by simp [strSpec, hcode, hpay]; omega
        rw [e]
        simpa [strSpec, Nat.add_assoc] using this
      · have hcode : strCode version false s = 97 := by unfold strCode; simp [ha, hlen]
        have hpay : strPayload version s = longLE s.length ++ s := by unfold strPayload; simp [ha, hlen]
        have := rObject_asciiLong cfg fuel depth hd1 97 false false (Or.inl ⟨rfl, rfl, rfl⟩) s hl st rest
          (by simpa [strSpec, hcode, hpay] using hst)
        rw [hobj] at this
        have e : (strSpec version s).ser.length = 5 + s.length := by
          have l4 : (longLE (s.length : Int)).length = 4 := rfl
          simp [strSpec, hcode, hpay, l4]; omega
        rw [e]
        simpa [strSpec, Nat.add_assoc] using this
    · have hcode : strCode version false s = 117 := by unfold strCode; simp [ha]
      have hpay : strPayload version s = longLE (utf8Bytes s).length ++ utf8Bytes s := by unfold strPayload; simp [ha]
      have := rObject_unicode cfg fuel depth hd1 117 false false (Or.inl ⟨rfl, rfl, rfl⟩) s hs hu st rest
        (by simpa [strSpec, hcode, hpay] using hst)
      rw [hobj] at this
      have e : (strSpec version s).ser.length = 5 + (utf8Bytes s).length := by
        have l4 : (longLE ((utf8Bytes s).length : Int)).length = 4 := rfl
        simp [strSpec, hcode, hpay, l4]; omega
      rw [e]
      simpa [strSpec, Nat.add_assoc] using this
  wf := by simp only [RSpec.wf, strSpec, List.length_cons]; omega
  hgt := rfl
  lay := fun _ => by simp [strSpec]
  root := fun _ => rfl
  noint := rfl

/-- **Leaves of a nested tree.** In a heap `h`, an `int`, `bytes`, `float` (from version 2), `complex` (from version 2)
or `str` (neither interned nor a cached singleton) object is a leaf of a tree (`Rt`), with the sizes the writer
allows: the tree theorems (`marshal-nested-roundtrip`) then hold for any tuple or list that has them as items. -/
def NestedLeaves : Prop :=
  (∀ (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) (a : Nat) (x : Int), h.get a = .int x →
    ((b15 x.natAbs).length : Int) ≤ size32Max → Rt cfg version ac h (.ref a) (intSpec x)) ∧
  (∀ (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) (a : Nat) (b : List Nat), h.get a = .bytes b → (∀ c ∈ b, c < 256) →
    (b.length : Int) ≤ size32Max → Rt cfg version ac h (.ref a) (bytesSpec b)) ∧
  (∀ (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) (a : Nat) (x : Binary64.F64), h.get a = .float x → 1 < version →
    Rt cfg version ac h (.ref a) (floatSpec x)) ∧
  (∀ (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) (a : Nat) (re im : Binary64.F64), h.get a = .complex re im → 1 < version →
    Rt cfg version ac h (.ref a) (complexSpec re im)) ∧
  (∀ (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) (a : Nat) (s : List Nat), h.get a = .str s false →
    (∀ c ∈ s, c ≤ 0x10FFFF) → (s.length : Int) ≤ size32Max → ((utf8Bytes s).length : Int) ≤ size32Max →
    cachedStr s = false → Rt cfg version ac h (.ref a) (strSpec version s))

theorem nestedLeaves_proven : NestedLeaves :=
  ⟨fun cfg version ac h a x hg hl => Rt.leaf a _ _ hg (intLeaf cfg version x hl),
   fun cfg version ac h a b hg hb hl => Rt.leaf a _ _ hg (bytesLeaf cfg version b hb hl),
   fun cfg version ac h a x hg hv => Rt.leaf a _ _ hg (floatLeaf cfg version hv x),
   fun cfg version ac h a re im hg hv => Rt.leaf a _ _ hg (complexLeaf cfg version hv re im),
   fun cfg version ac h a s hg hs hl hu hc => Rt.leaf a _ _ hg (strLeaf cfg version s hs hl hu hc)⟩

/-! ### A worked example (the trees are not vacuous)

The heap below holds `((None, True), [False, 100000])`; `marshal.dumps` of that value built from fresh objects
(`(tuple([None, True]), [False, int('100000')])`) is `)\x02)\x02NT[\x02\x00\x00\x00Fi\xa0\x86\x01\x00` at version 4
(`0xa9` instead of `)` for the outer tuple when a variable also holds it, which is the sharing the trees exclude). -/

def wHeap : Heap := [.tuple [some .none, some .true], .list [some .false, some (.ref 3)], .tuple [some (.ref 0), some (.ref 1)], .int 100000]

example : (tupleSSpec [tupleSSpec [atomSpec .none, atomSpec .true], listSpec [atomSpec .false, intSpec 100000]]).ser
    = [41, 2, 41, 2, 78, 84, 91, 2, 0, 0, 0, 70, 105, 160, 134, 1, 0] := by decide

theorem wRt (cfg : Cfg) (ac : Bool) (hm : 2 ≤ cfg.maxSlots) : Rt cfg 4 ac wHeap (.ref 2)
    (tupleSSpec [tupleSSpec [atomSpec .none, atomSpec .true], listSpec [atomSpec .false, intSpec 100000]]) := by
  have hat : ∀ v : Val, (v = .none ∨ v = .true ∨ v = .false) → AtomB v := by
    intro v hv
    rcases hv with rfl | rfl | rfl
    · exact ⟨78, rfl, by decide⟩
    · exact ⟨84, rfl, by decide⟩
    · exact ⟨70, rfl, by decide⟩
  refine Rt.tupS 2 [.ref 0, .ref 1] _ (by rfl) ?_ (by simp) (by decide) (by decide) (by simpa using hm)
  refine RtL.cons _ _ _ _ ?_ (RtL.cons _ _ _ _ ?_ RtL.nil)
  · refine Rt.tupS 0 [.none, .true] _ (by rfl) ?_ (by simp) (by decide) (by decide) (by simpa using hm)
    exact RtL.cons _ _ _ _ (Rt.atom _ (hat _ (by simp))) (RtL.cons _ _ _ _ (Rt.atom _ (hat _ (by simp))) RtL.nil)
  · refine Rt.lst 1 [.false, .ref 3] _ (by rfl) ?_ (by decide) (by simpa using hm)
    exact RtL.cons _ _ _ _ (Rt.atom _ (hat _ (by simp))) (RtL.cons _ _ _ _ (Rt.leaf 3 (.int 100000) _ (by rfl) (intLeaf cfg 4 100000 (by simp [b15, size32Max]))) RtL.nil)


theorem nested_witness (wcfg : WCfg) (cfg : Cfg) (hu : WGood wcfg) (hm : 2 ≤ cfg.maxSlots)
    (hst : 3 ≤ wcfg.stack) (ac : Bool) :
    dumpsCore wcfg wHeap (.ref 2) 4 ac = .ok [41, 2, 41, 2, 78, 84, 91, 2, 0, 0, 0, 70, 105, 160, 134, 1, 0] ∧
    loads cfg [41, 2, 41, 2, 78, 84, 91, 2, 0, 0, 0, 70, 105, 160, 134, 1, 0] =
      .ok (.ref 0, [.tuple [some (.ref 1), some (.ref 2)], .tuple [some .none, some .true],
        .list [some .false, some (.ref 3)], .int 100000]) := by
  have hh : (tupleSSpec [tupleSSpec [atomSpec .none, atomSpec .true], listSpec [atomSpec .false, intSpec 100000]]).hgt = 3 := by
    decide
  have := roundtrip_nested wcfg cfg wHeap 4 ac (.ref 2) _ hu (wRt cfg ac hm) (by omega) (by rw [hh]; decide)
  have e : (tupleSSpec [tupleSSpec [atomSpec .none, atomSpec .true], listSpec [atomSpec .false, intSpec 100000]]).ser
      = [41, 2, 41, 2, 78, 84, 91, 2, 0, 0, 0, 70, 105, 160, 134, 1, 0] := by decide
  rw [e] at this
  refine ⟨this.1, ?_⟩
  rw [this.2]
  rfl


/-! ### A dict with a `str` key: `{'ab': 7}` -/

def wHeapD : Heap := [.dict [(.ref 1, .ref 2)], .str [97, 98] false, .int 7]

theorem wRtD (cfg : Cfg) (ac : Bool) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    Rt cfg 4 ac wHeapD (.ref 0) (dictSSpec 4 [[97, 98]] [intSpec 7]) := by
  refine Rt.dictS 0 [[97, 98]] [.ref 1, .ref 2] [intSpec 7] (by rfl) ?_ (by rfl)
    (by intro s hs; simp at hs; subst hs; exact (strLeaf cfg 4 [97, 98] (by decide) (by simp [size32Max]) (by simp [utf8Bytes, UnicodeObj.utf8EncodeChar, size32Max]) (by decide)).R)
    (by simp) hs1 he1
  exact RtL.cons _ _ _ _ (Rt.leaf 1 (.str [97, 98] false) _ (by rfl) (strLeaf cfg 4 [97, 98] (by decide) (by simp [size32Max]) (by simp [utf8Bytes, UnicodeObj.utf8EncodeChar, size32Max]) (by decide)))
    (RtL.cons _ _ _ _ (Rt.leaf 2 (.int 7) _ (by rfl) (intLeaf cfg 4 7 (by simp [b15, size32Max]))) RtL.nil)

end PyLean.Pickle.Marshal
