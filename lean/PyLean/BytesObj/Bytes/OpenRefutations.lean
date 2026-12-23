import PyLean.BytesObj.Bytes.HeapProps

/-!
Kernel-verified refutation of `bytesobj-bytearray-iadd-extend-obj` (`IAddExtendObj`).
The registered `Prop` in `HeapProps.lean` is unchanged; it omits `h.ba.size ≤ baSizeMax`.
-/

namespace PyLean.BytesObj.Bytes.OpenRefutations

open PyLean PyLean.BytesObj.Bytes

private theorem baSetsliceLinear_same (b : BA) (lo : Int) :
    baSetsliceLinear b lo lo [] = .ok (baCopyIn b lo []) := by
  unfold baSetsliceLinear
  simp [Int.sub_self]

private theorem iAddExtendObj_aux (M : Int) (hM : M = baSizeMax) (hM_pos : 0 < M)
    (d : List Int) (hd_len : (d.length : Int) = M + 1)
    (h : IAddExtendObj) : False := by
  let st : H := { ba := { data := d } }
  have hres := (h st (.bytes []) [] rfl).1
  have hsz : st.ba.size = M + 1 := hd_len
  have hgt : M + 1 > baSizeMax - (0 : Int) := by omega
  have hic : (baIConcatE (.obj (.bytes [])) st).1 = .error memoryError := by
    unfold baIConcatE
    have hgb : getBufE (.obj (.bytes [])) = pure ⟨.bytes [], noRel⟩ := rfl
    simp only [E.attempt, hgb, curSize, Buf.len, hsz, noRel, throw, throwThe,
      MonadExceptOf.throw, bind, E.bind, pure, E.pure, List.length_nil, Int.ofNat_zero,
      hgt, ↓reduceIte]
  have hext : (baExtendE (.obj (.bytes [])) st).1 = .ok () := by
    unfold baExtendE
    have hbc : (Arg.obj (.bytes [])).bufferCheck = true := rfl
    have hgb : getBufE (.obj (.bytes [])) = pure ⟨.bytes [], noRel⟩ := rfl
    simp only [hbc, ↓reduceIte, curSize, baSetsliceE, E.attempt, hgb, Buf.read, noRel, seqData,
      liftBA, hsz, bind, E.bind, pure, E.pure, E.lift, List.map_nil,
      show ¬ (M + 1 < 0) by omega, show ¬ (M + 1 > M + 1) by omega]
    rw [baSetsliceLinear_same]
  rw [hic, hext] at hres
  cases hres

/-- `IAddExtendObj` omits `h.ba.size ≤ baSizeMax`: with `h.ba.data.length = baSizeMax + 1`
and `o = .bytes []` (`t = []`), `baIConcatE` raises `MemoryError` while `baExtendE` takes
the `growth = 0` branch of `baSetsliceLinear` and succeeds. -/
theorem iAddExtendObj_refuted : ¬ IAddExtendObj := by
  intro h
  have hmax_pos : (0 : Int) < baSizeMax := by decide
  have hex : ∃ d : List Int, (d.length : Int) = baSizeMax + 1 :=
    ⟨List.replicate (baSizeMax.toNat + 1) 0, by rw [List.length_replicate]; omega⟩
  obtain ⟨d, hd⟩ := hex
  exact iAddExtendObj_aux baSizeMax rfl hmax_pos d hd h

end PyLean.BytesObj.Bytes.OpenRefutations
