import PyLean.Pickle.Marshal.NestedLeaves

/-!
# A dict with atom, `str`, int, bytes and tuple keys

A witness for `Rt.dictM` (`NestedDictM`): the keys are a singleton constant, a `str` object, an int, a bytes object,
`True` and a tuple of an int and a `str`, in that order, so the reader allocates the dict, then the `str`, the int, the
bytes, the tuple and the tuple's items. `NestedRoundTrips` is stated for every `Rt` tree, so it
covers every mixed-key dict; this instance fixes the bytes and the heap. Checked against CPython 3.15.2:
`marshal.dumps({None: False, ''.join(['a','b']): None, int('100000'): ..., bytes([120, 121]): True, True: StopIteration, (None, True, int('100001'), ''.join(['c', 'd']), float('0.5')): None}, 4)` is
`[123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 115, 2, 0, 0, 0, 120, 121, 84, 84, 83, 41, 5, 78, 84, 105, 161, 134, 1, 0, 122, 2, 99, 100, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 48]`, and version 3 writes the string as `u` with a 32-bit length.
-/

namespace PyLean.Pickle.Marshal
open PyLean

def wHeapM : Heap :=
  [.dict [(.none, .false), (.ref 1, .none), (.ref 2, .ellipsis), (.ref 3, .true), (.true, .stopIter),
    (.ref 4, .none)],
   .str [97, 98] false, .int 100000, .bytes [120, 121], .tuple [some .none, some .true, some (.ref 5), some (.ref 6), some (.ref 7)], .int 100001, .str [99, 100] false,
    .float (Binary64.F64.ofBits 0x3FE0000000000000)]

theorem wRtM (cfg : Cfg) (ac : Bool) (hmax : 5 ≤ cfg.maxSlots) (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack) :
    Rt cfg 4 ac wHeapM (.ref 0)
      (dictMSpec 4 [.a .none, .s [97, 98], .i 100000, .b [120, 121], .a .true, .t [.a .none, .a .true, .o (.int 100001), .o (.str [99, 100] false), .o (.float (Binary64.F64.ofBits 0x3FE0000000000000))]]
        [atomSpec .false, atomSpec .none, atomSpec .ellipsis, atomSpec .true, atomSpec .stopIter, atomSpec .none]) := by
  have hstr := (strLeaf cfg 4 [97, 98] (by decide) (by simp [size32Max]) (by simp [utf8Bytes, UnicodeObj.utf8EncodeChar, size32Max]) (by decide))
  have hint := intLeaf cfg 4 100000 (by simp [b15, size32Max])
  have hfl := floatLeaf cfg 4 (by decide) (Binary64.F64.ofBits 0x3FE0000000000000)
  have hi1 := intLeaf cfg 4 100001 (by simp [b15, size32Max])
  have hi2 := (strLeaf cfg 4 [99, 100] (by decide) (by simp [size32Max]) (by simp [utf8Bytes, UnicodeObj.utf8EncodeChar, size32Max]) (by decide))
  have hby := bytesLeaf cfg 4 [120, 121] (by decide) (by simp [size32Max])
  have hA : ∀ v, AtomB v → (atomSpec v).ok cfg := fun v hv => atomSpec_ok cfg v hv
  have hsep : [KD.a .none, .s [97, 98], .i 100000, .b [120, 121], .a .true, .t [.a .none, .a .true, .o (.int 100001), .o (.str [99, 100] false), .o (.float (Binary64.F64.ofBits 0x3FE0000000000000))]].Pairwise KDsep2 := by
    simp [KDsep2, KDsep, kn, fnum, TSep, toKD]
  refine Rt.dictM 0 [.a .none, .s [97, 98], .i 100000, .b [120, 121], .a .true, .t [.a .none, .a .true, .o (.int 100001), .o (.str [99, 100] false), .o (.float (Binary64.F64.ofBits 0x3FE0000000000000))]]
    [.none, .false, .ref 1, .none, .ref 2, .ellipsis, .ref 3, .true, .true, .stopIter, .ref 4, .none]
    [atomSpec .false, atomSpec .none, atomSpec .ellipsis, atomSpec .true, atomSpec .stopIter, atomSpec .none] (by rfl) ?_ (by rfl)
    (by
      intro d hd; simp at hd
      rcases hd with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hA _ ⟨_, rfl, by decide⟩
      · exact hstr.R
      · exact hint.R
      · exact hby.R
      · exact hA _ ⟨_, rfl, by decide⟩
      · exact tupleSSpec_ok cfg [atomSpec .none, atomSpec .true, intSpec 100001, strSpec 4 [99, 100], floatSpec (Binary64.F64.ofBits 0x3FE0000000000000)]
          (by intro r hr; simp at hr; rcases hr with rfl | rfl | rfl | rfl | rfl; exact hA _ ⟨_, rfl, by decide⟩; exact hA _ ⟨_, rfl, by decide⟩; exact hi1.R; exact hi2.R; exact hfl.R) (by simp) (by simp) hmax)
    (by
      intro d hd; simp at hd
      rcases hd with rfl | rfl | rfl | rfl | rfl | rfl
      · exact ⟨_, rfl, by decide⟩
      · trivial
      · trivial
      · trivial
      · exact ⟨_, rfl, by decide⟩
      · intro o ho; simp at ho
        rcases ho with rfl | rfl | rfl | rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
        · exact Or.inl ⟨_, rfl⟩
        · exact Or.inr (Or.inl ⟨_, rfl⟩)
        · exact Or.inr (Or.inr (Or.inr ⟨_, rfl⟩)))
    hsep hs1 he1
  exact RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .false ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 1 (.str [97, 98] false) _ (by rfl) hstr)
    (RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 2 (.int 100000) _ (by rfl) hint)
    (RtL.cons _ _ _ _ (Rt.atom .ellipsis ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 3 (.bytes [120, 121]) _ (by rfl) hby)
    (RtL.cons _ _ _ _ (Rt.atom .true ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .true ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .stopIter ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.tupS 4 [.none, .true, .ref 5, .ref 6, .ref 7] [atomSpec .none, atomSpec .true, intSpec 100001, strSpec 4 [99, 100], floatSpec (Binary64.F64.ofBits 0x3FE0000000000000)] (by rfl)
      (RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
      (RtL.cons _ _ _ _ (Rt.atom .true ⟨_, rfl, by decide⟩)
      (RtL.cons _ _ _ _ (Rt.leaf 5 (.int 100001) _ (by rfl) hi1)
      (RtL.cons _ _ _ _ (Rt.leaf 6 (.str [99, 100] false) _ (by rfl) hi2)
        (RtL.cons _ _ _ _ (Rt.leaf 7 (.float (Binary64.F64.ofBits 0x3FE0000000000000)) _ (by rfl) hfl) RtL.nil)))))
      (by simp) (by decide) (by simp) hmax)
    (RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩) RtL.nil)))))))))))

/-- `marshal.dumps` of that dict at version 4 writes exactly those bytes, and `marshal.loads` of them gives the
dict back, with the `str`, the int, the bytes, the tuple key and its two leaf items at heap addresses 1 to 6. -/
theorem mixedDict_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool) (hu : WGood wcfg) (hst : 4 ≤ wcfg.stack) (hmax : 5 ≤ cfg.maxSlots)
    (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapM (.ref 0) 4 ac = .ok [123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 115, 2, 0, 0, 0, 120, 121, 84, 84, 83, 41, 5, 78, 84, 105, 161, 134, 1, 0, 122, 2, 99, 100, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 48] ∧
    loads cfg [123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 115, 2, 0, 0, 0, 120, 121, 84, 84, 83, 41, 5, 78, 84, 105, 161, 134, 1, 0, 122, 2, 99, 100, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 48] = .ok (.ref 0, wHeapM) :=
  (nestedRoundTrips_proven.2 wcfg cfg wHeapM 4 ac _ _ hu (wRtM cfg ac hmax hs1 he1) (by simpa [dictMSpec, hgtSeq, interleaveM, keySpec, atomSpec, strSpec, intSpec, bytesSpec, tupleSSpec, rootsAll, layAll, needSeq, objSpec, tiSpec, floatSpec] using hst)
    (by simp [dictMSpec, hgtSeq, interleaveM, keySpec, atomSpec, strSpec, intSpec, bytesSpec, tupleSSpec, rootsAll, layAll, needSeq, objSpec, tiSpec, floatSpec, maxDepth])).imp id (fun h => h.1) |> fun h => ⟨h.1, h.2⟩

/-! ### A float key: `{0.5: None, 100000: True}` -/

def wHeapF : Heap := [.dict [(.ref 1, .none), (.ref 2, .true)], .float (Binary64.F64.ofBits 0x3FE0000000000000), .int 100000]

theorem wRtF (cfg : Cfg) (ac : Bool) (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack) :
    Rt cfg 4 ac wHeapF (.ref 0)
      (dictMSpec 4 [.f (Binary64.F64.ofBits 0x3FE0000000000000), .i 100000] [atomSpec .none, atomSpec .true]) := by
  have hfl := floatLeaf cfg 4 (by decide) (Binary64.F64.ofBits 0x3FE0000000000000)
  have hint := intLeaf cfg 4 100000 (by simp [b15, size32Max])
  have hsep : [KD.f (Binary64.F64.ofBits 0x3FE0000000000000), .i 100000].Pairwise KDsep2 := by
    simp [KDsep2, KDsep, kn, fnum, fiEq]
    decide
  refine Rt.dictM 0 [.f (Binary64.F64.ofBits 0x3FE0000000000000), .i 100000] [.ref 1, .none, .ref 2, .true]
    [atomSpec .none, atomSpec .true] (by rfl) ?_ (by rfl)
    (by
      intro d hd; simp at hd
      rcases hd with rfl | rfl
      · exact hfl.R
      · exact hint.R)
    (by
      intro d hd; simp at hd
      rcases hd with rfl | rfl <;> trivial)
    hsep hs1 he1
  exact RtL.cons _ _ _ _ (Rt.leaf 1 _ _ (by rfl) hfl)
    (RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 2 (.int 100000) _ (by rfl) hint)
    (RtL.cons _ _ _ _ (Rt.atom .true ⟨_, rfl, by decide⟩) RtL.nil)))

/-- `marshal.dumps({0.5: None, 100000: True}, 4)` (CPython 3.15.2: `{`, `g` and the eight bytes of 0.5, `N`, `i` and
the int, `T`, `0`) is written by the model and read back to the same heap. -/
theorem floatKey_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool) (hu : WGood wcfg) (hst : 3 ≤ wcfg.stack)
    (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapF (.ref 0) 4 ac = .ok [123, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 105, 160, 134, 1, 0, 84, 48] ∧
    loads cfg [123, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 105, 160, 134, 1, 0, 84, 48] = .ok (.ref 0, wHeapF) :=
  (nestedRoundTrips_proven.2 wcfg cfg wHeapF 4 ac _ _ hu (wRtF cfg ac hs1 he1)
    (by simpa [dictMSpec, hgtSeq, interleaveM, keySpec, atomSpec, floatSpec, intSpec] using hst)
    (by simp [dictMSpec, hgtSeq, interleaveM, keySpec, atomSpec, floatSpec, intSpec, maxDepth])).imp id (fun h => h.1) |> fun h => ⟨h.1, h.2⟩

end PyLean.Pickle.Marshal
