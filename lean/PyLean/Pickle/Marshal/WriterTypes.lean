import PyLean.Pickle.Marshal.Entry

/-!
# `w_complex_object`: what each type writes

For every `str`, `bytearray` and binary `complex` object, the bytes `w_complex_object`
(marshal.c:500-776) writes: the type code the version and the flags choose, and the payload. The
`FLAG_REF` bit is whatever `w_ref` asked for (`0` or `128`), so the statements say "for some
`f ∈ {0, 128}`".
-/

namespace PyLean.Pickle.Marshal
open PyLean
open PyLean.Binary64 (F64)

/-- The type code of a `str` before `FLAG_REF` (marshal.c:529-566). -/
def strCode (version : Int) (interned : Bool) (s : List Nat) : Nat :=
  if version ≥ 4 ∧ isAscii s = true then
    if s.length < 256 then (if interned then 90 else 122) else (if interned then 65 else 97)
  else if version ≥ 3 ∧ interned = true then 116 else 117

/-- The payload of a `str`: a one-byte length and the ASCII, a 32-bit length and the ASCII, or the
32-bit length of the UTF-8 (`surrogatepass`) bytes and those. -/
def strPayload (version : Int) (s : List Nat) : List Nat :=
  if version ≥ 4 ∧ isAscii s = true then
    if s.length < 256 then s.length :: s else longLE s.length ++ s
  else longLE (utf8Bytes s).length ++ utf8Bytes s

theorem utf8Bytes_lt (s : List Nat) (hs : ∀ c ∈ s, c ≤ 0x10FFFF) : ∀ c ∈ utf8Bytes s, c < 256 := by
  intro c hc
  simp only [utf8Bytes, List.mem_flatMap] at hc
  obtain ⟨ch, hch, hc⟩ := hc
  have := hs ch hch
  unfold UnicodeObj.utf8EncodeChar at hc
  repeat' split at hc
  all_goals simp at hc
  all_goals omega

theorem isAscii_lt (s : List Nat) (h : isAscii s = true) : ∀ c ∈ s, c < 256 := by
  intro c hc
  simp only [isAscii, List.all_eq_true, decide_eq_true_eq] at h
  have := h c hc; omega

theorem dumps_str (wcfg : WCfg) (h : Heap) (a : Nat) (s : List Nat) (interned : Bool)
    (hx : h.get a = .str s interned) (hs : ∀ c ∈ s, c ≤ 0x10FFFF)
    (hl : (s.length : Int) ≤ size32Max) (hu : ((utf8Bytes s).length : Int) ≤ size32Max)
    (version : Int) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((strCode version interned s + f) :: strPayload version s) := by
  refine dumps_obj_ok_any wcfg h a version ac hst (fun f => (strCode version interned s + f) :: strPayload version s) ?_
  intro f hf
  have hf' : f % 256 = f := by rcases hf with rfl | rfl <;> rfl
  rw [wComplexObject]
  simp only [hx]
  have hf0 : f ≤ 128 := by rcases hf with rfl | rfl <;> omega
  unfold strCode strPayload
  by_cases ha : version ≥ 4 ∧ isAscii s = true
  · have hb := isAscii_lt s ha.2
    by_cases hlen : s.length < 256
    · have hm : s.length % 256 = s.length := Nat.mod_eq_of_lt hlen
      by_cases hi : interned = true
      · simp only [ha, hlen, hi, and_self, Bool.and_true, decide_true, if_true]
        exact (((Writes.out (wByte_writes _)).seq (Writes.out (wShortPString_writes s hb))).congr
          (by simp [List.cons.injEq, hm]; omega))
      · simp only [ha, hlen, hi, and_self, Bool.and_true, decide_true, if_true, if_false]
        exact (((Writes.out (wByte_writes _)).seq (Writes.out (wShortPString_writes s hb))).congr
          (by simp [List.cons.injEq, hm]; omega))
    · by_cases hi : interned = true
      · simp only [ha, hlen, hi, and_self, Bool.and_true, decide_true, if_true, if_false]
        exact (((Writes.out (wByte_writes _)).seq (Writes.out (wPString_writes s hb hl))).congr
          (by simp [List.cons.injEq]; omega))
      · simp only [ha, hlen, hi, and_self, Bool.and_true, decide_true, if_true, if_false]
        exact (((Writes.out (wByte_writes _)).seq (Writes.out (wPString_writes s hb hl))).congr
          (by simp [List.cons.injEq]; omega))
  · have hb := utf8Bytes_lt s hs
    by_cases h3 : version ≥ 3 <;> by_cases hi2 : interned = true <;>
    · simp [ha, h3, hi2]
      exact (((Writes.out (wByte_writes _)).seq (Writes.out (wPString_writes _ hb hu))).congr
        (by simp [List.cons.injEq]; omega))

theorem dumps_bytearray (wcfg : WCfg) (h : Heap) (a : Nat) (b : List Nat) (hx : h.get a = .bytearray b)
    (hb : ∀ c ∈ b, c < 256) (hl : (b.length : Int) ≤ size32Max) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((115 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) ::
        (longLE b.length ++ b)) := by
  refine dumps_obj_ok wcfg h a version ac hst (by simp [isInternedStr, hx]) (by simp [marksIncomplete, hx])
    (fun f => (115 + f) :: (longLE b.length ++ b)) ?_
  intro f hf
  rw [wComplexObject]
  simp only [hx]
  have := (wByte_writes (115 + f)).seq (wPString_writes b hb hl)
  refine this.congr ?_
  have : (115 + f) % 256 = 115 + f := by rcases hf with rfl | rfl <;> rfl
  simp [this]

theorem dumps_complex (wcfg : WCfg) (h : Heap) (a : Nat) (re im : F64) (hx : h.get a = .complex re im)
    (version : Int) (hv : 1 < version) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((121 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) ::
        (leBytes8 re ++ leBytes8 im)) := by
  refine dumps_obj_ok wcfg h a version ac hst (by simp [isInternedStr, hx]) (by simp [marksIncomplete, hx])
    (fun f => (121 + f) :: (leBytes8 re ++ leBytes8 im)) ?_
  intro f hf
  rw [wComplexObject]
  simp only [hx, hv, ite_true]
  have := (wByte_writes (121 + f)).seq
    ((wString_writes _ (leBytes8_lt re)).seq (wString_writes _ (leBytes8_lt im)))
  refine this.congr ?_
  have : (121 + f) % 256 = 121 + f := by rcases hf with rfl | rfl <;> rfl
  simp [this]

/-- **What `w_complex_object` writes for strings, bytearrays and complex numbers** (marshal.c:500-776), for
every value. A `str` (code points up to `0x10FFFF`, lengths within `SIZE32_MAX`) is `z`/`Z` (ASCII below 256
characters, from version 4; interned is `Z`), `a`/`A` (longer ASCII), `t` (interned, version 3 and up) or `u`
(`strCode`), each with `FLAG_REF` when `w_ref` asked for it, then its `strPayload`; a `bytearray` is `s` with
its 32-bit length and bytes, as `bytes` is; a complex number from version 2 is `y` and its two little-endian
doubles. -/
def WriterTypes : Prop :=
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (s : List Nat) (interned : Bool), h.get a = .str s interned →
    (∀ c ∈ s, c ≤ 0x10FFFF) → (s.length : Int) ≤ size32Max → ((utf8Bytes s).length : Int) ≤ size32Max →
    ∀ (version : Int) (ac : Bool), 1 ≤ wcfg.stack →
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac =
      .ok ((strCode version interned s + f) :: strPayload version s)) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (b : List Nat), h.get a = .bytearray b → (∀ c ∈ b, c < 256) →
    (b.length : Int) ≤ size32Max → ∀ (version : Int) (ac : Bool), 1 ≤ wcfg.stack →
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((115 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) ::
        (longLE b.length ++ b))) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (re im : F64), h.get a = .complex re im → ∀ (version : Int),
    1 < version → ∀ (ac : Bool), 1 ≤ wcfg.stack →
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((121 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) ::
        (leBytes8 re ++ leBytes8 im)))

theorem writerTypes_proven : WriterTypes :=
  ⟨fun wcfg h a s i hx hs hl hu version ac hst => dumps_str wcfg h a s i hx hs hl hu version ac hst,
   fun wcfg h a b hx hb hl version ac hst => dumps_bytearray wcfg h a b hx hb hl version ac hst,
   fun wcfg h a re im hx version hv ac hst => dumps_complex wcfg h a re im hx version hv ac hst⟩

end PyLean.Pickle.Marshal
