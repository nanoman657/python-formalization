import PyLean.Pickle.Marshal.NestedLeaves

/-!
# A dict with atom and `str` keys: `{None: False, 'ab': None, True: ...}`

A witness for `Rt.dictM` (`NestedDictM`): the keys are two singleton constants and a `str` object, in that order,
so the reader allocates the dict and then only the `str`. `NestedRoundTrips` is stated for every `Rt` tree, so it
covers every mixed-key dict; this instance fixes the bytes and the heap. Checked against CPython 3.15.2:
`marshal.dumps({None: False, ''.join(['a','b']): None, True: ...}, 4)` is
`[123, 78, 70, 122, 2, 97, 98, 78, 84, 46, 48]`, and version 3 writes the string as `u` with a 32-bit length.
-/

namespace PyLean.Pickle.Marshal
open PyLean

def wHeapM : Heap := [.dict [(.none, .false), (.ref 1, .none), (.true, .ellipsis)], .str [97, 98] false]

theorem wRtM (cfg : Cfg) (ac : Bool) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    Rt cfg 4 ac wHeapM (.ref 0)
      (dictMSpec 4 [.a .none, .s [97, 98], .a .true] [atomSpec .false, atomSpec .none, atomSpec .ellipsis]) := by
  have hstr := (strLeaf cfg 4 [97, 98] (by decide) (by simp [size32Max]) (by simp [utf8Bytes, UnicodeObj.utf8EncodeChar, size32Max]) (by decide))
  have hA : ∀ v, AtomB v → (atomSpec v).ok cfg := fun v hv => atomSpec_ok cfg v hv
  refine Rt.dictM 0 [.a .none, .s [97, 98], .a .true] [.none, .false, .ref 1, .none, .true, .ellipsis]
    [atomSpec .false, atomSpec .none, atomSpec .ellipsis] (by rfl) ?_ (by rfl)
    (by intro d hd; simp at hd; rcases hd with rfl | rfl | rfl <;> simp [keySpec] <;> first | exact hstr.R | exact hA _ ⟨_, rfl, by decide⟩)
    (by intro d hd; simp at hd; rcases hd with rfl | rfl | rfl <;> simp [KDgood] <;> exact ⟨_, rfl, by decide⟩)
    (by decide) hs1 he1
  exact RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .false ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.leaf 1 (.str [97, 98] false) _ (by rfl) hstr)
    (RtL.cons _ _ _ _ (Rt.atom .none ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .true ⟨_, rfl, by decide⟩)
    (RtL.cons _ _ _ _ (Rt.atom .ellipsis ⟨_, rfl, by decide⟩) RtL.nil)))))

/-- `marshal.dumps` of that dict at version 4 writes exactly those bytes, and `marshal.loads` of them gives the
dict back, with the `str` at heap address 1. -/
theorem mixedDict_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool) (hu : WGood wcfg) (hst : 3 ≤ wcfg.stack)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapM (.ref 0) 4 ac = .ok [123, 78, 70, 122, 2, 97, 98, 78, 84, 46, 48] ∧
    loads cfg [123, 78, 70, 122, 2, 97, 98, 78, 84, 46, 48] = .ok (.ref 0, wHeapM) :=
  (nestedRoundTrips_proven.2 wcfg cfg wHeapM 4 ac _ _ hu (wRtM cfg ac hs1 he1) (by simpa [dictMSpec, hgtSeq, atomSpec] using hst)
    (by simp [dictMSpec, hgtSeq, atomSpec, maxDepth])).imp id (fun h => h.1) |> fun h => ⟨h.1, h.2⟩

end PyLean.Pickle.Marshal
