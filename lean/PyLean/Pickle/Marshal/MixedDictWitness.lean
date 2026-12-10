import PyLean.Pickle.Marshal.NestedLeaves

/-!
# A dict with atom, `str` and int keys: `{None: False, 'ab': None, 100000: ..., True: StopIteration}`

A witness for `Rt.dictM` (`NestedDictM`): the keys are a singleton constant, a `str` object, an int and `True`, in
that order, so the reader allocates the dict, then the `str`, then the int. `NestedRoundTrips` is stated for every `Rt` tree, so it
covers every mixed-key dict; this instance fixes the bytes and the heap. Checked against CPython 3.15.2:
`marshal.dumps({None: False, ''.join(['a','b']): None, int('100000'): ..., True: StopIteration}, 4)` is
`[123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 84, 83, 48]`, and version 3 writes the string as `u` with a 32-bit length.
-/

namespace PyLean.Pickle.Marshal
open PyLean

def wHeapM : Heap :=
  [.dict [(.none, .false), (.ref 1, .none), (.ref 2, .ellipsis), (.true, .stopIter)], .str [97, 98] false, .int 100000]

theorem wRtM (cfg : Cfg) (ac : Bool) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    Rt cfg 4 ac wHeapM (.ref 0)
      (dictMSpec 4 [.a .none, .s [97, 98], .i 100000, .a .true]
        [atomSpec .false, atomSpec .none, atomSpec .ellipsis, atomSpec .stopIter]) := by
  have hstr := (strLeaf cfg 4 [97, 98] (by decide) (by simp [size32Max]) (by simp [utf8Bytes, UnicodeObj.utf8EncodeChar, size32Max]) (by decide))
  have hint := intLeaf cfg 4 100000 (by simp [b15, size32Max])
  have hA : ∀ v, AtomB v → (atomSpec v).ok cfg := fun v hv => atomSpec_ok cfg v hv
  have hsep : [KD.a .none, .s [97, 98], .i 100000, .a .true].Pairwise KDsep := by
    simp [KDsep, kn]
  refine Rt.dictM 0 [.a .none, .s [97, 98], .i 100000, .a .true]
    [.none, .false, .ref 1, .none, .ref 2, .ellipsis, .true, .stopIter]
    [atomSpec .false, atomSpec .none, atomSpec .ellipsis, atomSpec .stopIter] (by rfl) ?_ (by rfl)
    (by
      intro d hd; simp at hd
      rcases hd with rfl | rfl | rfl | rfl
      · exact hA _ ⟨_, rfl, by decide⟩
      · exact hstr.R
      · exact hint.R
      · exact hA _ ⟨_, rfl, by decide⟩)
    (by
      intro d hd; simp at hd
      rcases hd with rfl | rfl | rfl | rfl
      · exact ⟨_, rfl, by decide⟩
      · trivial
      · trivial
      · exact ⟨_, rfl, by decide⟩)
    hsep hs1 he1
  exact RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .false ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 1 (.str [97, 98] false) _ (by rfl) hstr)
    (RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 2 (.int 100000) _ (by rfl) hint)
    (RtL.cons _ _ _ _ (Rt.atom .ellipsis ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .true ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .stopIter ⟨_, rfl, by decide⟩) RtL.nil)))))))

/-- `marshal.dumps` of that dict at version 4 writes exactly those bytes, and `marshal.loads` of them gives the
dict back, with the `str` at heap address 1 and the int at 2. -/
theorem mixedDict_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool) (hu : WGood wcfg) (hst : 3 ≤ wcfg.stack)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapM (.ref 0) 4 ac = .ok [123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 84, 83, 48] ∧
    loads cfg [123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 84, 83, 48] = .ok (.ref 0, wHeapM) :=
  (nestedRoundTrips_proven.2 wcfg cfg wHeapM 4 ac _ _ hu (wRtM cfg ac hs1 he1) (by simpa [dictMSpec, hgtSeq, atomSpec] using hst)
    (by simp [dictMSpec, hgtSeq, atomSpec, maxDepth])).imp id (fun h => h.1) |> fun h => ⟨h.1, h.2⟩

end PyLean.Pickle.Marshal
