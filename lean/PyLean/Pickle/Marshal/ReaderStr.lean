import PyLean.Pickle.Marshal.ReaderSets
import PyLean.UnicodeObj.CodecProps

/-!
# `r_object`: `str` objects (`TYPE_UNICODE`, `TYPE_INTERNED`), and the round trip of every string

`readUnicode` (marshal.c:1389-1423) reads a 32-bit byte count and decodes the bytes with
`PyUnicode_DecodeUTF8(buf, n, "surrogatepass")`.  The writer encodes with `surrogatepass`, so a lone surrogate
is written as the three bytes `ED A0..BF xx`.  The decoder meets those as an invalid continuation byte
(`utf8Step` gives `err 2`) and calls the `surrogatepass` handler, which reads the surrogate back
(`surrogatePassRead`) and resumes three bytes on.  `utf8Loop_sp` walks the decoder over the encoding of any string
of code points; the other characters are decoded as in `UnicodeObj`.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.UnicodeObj

theorem sur_step (c : Nat) (h1 : 0xD800 ≤ c) (h2 : c ≤ 0xDFFF) (r : List Nat) :
    utf8Step (utf8EncodeChar c ++ r) = .err 2 := by
  have e : utf8EncodeChar c = [0xe0 + c / 4096, 0x80 + c / 64 % 64, 0x80 + c % 64] := by
    unfold utf8EncodeChar
    rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]
  rw [e]
  have h13 : c / 4096 = 13 := by omega
  rw [h13]
  exact utf8RejectsForbidden_proven.2.2.1 (0x80 + c / 64 % 64) (0x80 + c % 64) r (by omega)

theorem and_small : ∀ a : Nat, a < 64 → ((0x80 + a) &&& 0x3f = a ∧ (0x80 + a) &&& 0xc0 = 0x80) := by decide

theorem sur_read (c : Nat) (h1 : 0xD800 ≤ c) (h2 : c ≤ 0xDFFF) (r : List Nat) :
    surrogatePassRead .utf8 (utf8EncodeChar c ++ r) = c := by
  have e : utf8EncodeChar c = [0xe0 + c / 4096, 0x80 + c / 64 % 64, 0x80 + c % 64] := by
    unfold utf8EncodeChar
    rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]
  have h13 : c / 4096 = 13 := by omega
  obtain ⟨a1, a2⟩ := and_small (c / 64 % 64) (by omega)
  obtain ⟨b1, b2⟩ := and_small (c % 64) (by omega)
  rw [e, h13]
  simp only [List.cons_append, surrogatePassRead]
  have hh : (0xe0 + 13) &&& 0xf0 = 0xe0 := by decide
  have hh2 : (0xe0 + 13) &&& 0x0f = 13 := by decide
  rw [hh, a2, b2, a1, b1, hh2]
  simp
  omega

theorem utf8Loop_sp (input : UnicodeObj.Bytes) (s : Str) (hs : ∀ c ∈ s, c ≤ maxUnicode) (fuel pos : Nat) (out : Str)
    (hf : s.length < fuel) (hin : input.drop pos = s.flatMap utf8EncodeChar) :
    utf8DecodeLoop input .surrogatepass false fuel pos (s.flatMap utf8EncodeChar) out =
      .ok (out ++ s, pos + (s.flatMap utf8EncodeChar).length) := by
  induction s generalizing fuel pos out with
  | nil =>
    cases fuel with
    | zero => omega
    | succ fuel => simp [utf8DecodeLoop]
  | cons c cs ih =>
    cases fuel with
    | zero => omega
    | succ fuel =>
      simp only [List.length_cons] at hf
      have hc := hs c List.mem_cons_self
      have hcs : ∀ x ∈ cs, x ≤ maxUnicode := fun x hx => hs x (List.mem_cons_of_mem _ hx)
      have hne := utf8EncodeChar_ne c
      simp only [List.flatMap_cons] at hin ⊢
      cases hsc : isSurrogate c with
      | false =>
        have hsur : isSurrogate c = false := hsc
        have hstep := utf8Step_char c (cs.flatMap utf8EncodeChar) hc hsur
        generalize hrest : utf8EncodeChar c ++ cs.flatMap utf8EncodeChar = rest at *
        cases rest with
        | nil =>
          have := List.append_eq_nil_iff.1 hrest
          exact absurd this.1 hne
        | cons b0 tl =>
          simp only [utf8DecodeLoop, hstep]
          rw [← hrest, List.drop_left]
          have hin' : input.drop (pos + (utf8EncodeChar c).length) = cs.flatMap utf8EncodeChar := by
            rw [← List.drop_drop, hin, ← hrest, List.drop_left]
          rw [ih hcs fuel _ _ (by omega) hin']
          simp [Nat.add_assoc]
      | true =>
        have hsur' : 0xD800 ≤ c ∧ c ≤ 0xDFFF := by
          simp only [isSurrogate, Bool.and_eq_true, decide_eq_true_eq] at hsc
          exact hsc
        have hstep := sur_step c hsur'.1 hsur'.2 (cs.flatMap utf8EncodeChar)
        have hrd := sur_read c hsur'.1 hsur'.2 (cs.flatMap utf8EncodeChar)
        have hlen : (utf8EncodeChar c).length = 3 := by
          have e : utf8EncodeChar c = [0xe0 + c / 4096, 0x80 + c / 64 % 64, 0x80 + c % 64] := by
            unfold utf8EncodeChar
            rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]
          rw [e]; rfl
        generalize hrest : utf8EncodeChar c ++ cs.flatMap utf8EncodeChar = rest at *
        cases rest with
        | nil =>
          have := List.append_eq_nil_iff.1 hrest
          exact absurd this.1 hne
        | cons b0 tl =>
          have hlen2 : input.length - pos ≥ EncCode.bytelength .utf8 := by
            have := congrArg List.length hin
            simp only [List.length_drop, List.length_cons] at this
            have h3 : (b0 :: tl).length ≥ 3 := by
              rw [← hrest]; simp only [List.length_append, hlen]; omega
            simp only [List.length_cons] at h3
            simp [EncCode.bytelength]; omega
          simp only [utf8DecodeLoop, hstep, decodeHandlerCall]
          simp only [Bool.false_and, Bool.and_false, hlen2, ite_true]
          have hb3 : EncCode.utf8.bytelength = 3 := rfl
          have hne3 : (EncCode.utf8 == EncCode.unknown) = false := rfl
          have hin' : input.drop (pos + 3) = cs.flatMap utf8EncodeChar := by
            rw [← hlen, ← List.drop_drop, hin, ← hrest, List.drop_left]
          simp only [Bool.false_eq_true, ite_false, hin, hrd, hsc, hne3, hb3, ite_true]
          rw [hin']
          rw [ih hcs fuel _ _ (by omega) hin']
          have hl2 : (b0 :: tl).length = 3 + (cs.flatMap utf8EncodeChar).length := by
            rw [← hrest]; simp only [List.length_append, hlen]
          simp only [hl2, List.append_assoc, List.singleton_append]
          simp [Nat.add_assoc]


theorem utf8Decode_sp (s : Str) (hs : ∀ c ∈ s, c ≤ maxUnicode) :
    utf8Decode (s.flatMap utf8EncodeChar) .surrogatepass = .ok s := by
  unfold utf8Decode
  rw [utf8Loop_sp (s.flatMap utf8EncodeChar) s hs _ 0 [] (by have := length_le_flatMap s; omega) (by simp)]
  simp only [List.nil_append, bind, Except.bind]

theorem unicodeBody (fl i : Bool) (s : Str) (hs : ∀ c ∈ s, c ≤ maxUnicode)
    (hl : ((utf8Bytes s).length : Int) ≤ size32Max) (st : RSt) (rest : List Nat)
    (hst : st.data.drop st.pos = longLE (utf8Bytes s).length ++ (utf8Bytes s ++ rest)) :
    (readUnicode fl i).run st =
      .ok (some (.ref st.heap.length), { st with pos := st.pos + 4 + (utf8Bytes s).length, heap := st.heap ++ [strObj s i], refs := if fl then st.refs ++ [some (.ref st.heap.length)] else st.refs }) := by
  have hlo : -(2 ^ 31) ≤ ((utf8Bytes s).length : Int) ∧ ((utf8Bytes s).length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize ((utf8Bytes s).length : Int) "string" = (pure (utf8Bytes s).length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ (((utf8Bytes s).length : Int) < 0 ∨ ((utf8Bytes s).length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have hdec := utf8Decode_sp s hs
  have hb : utf8Bytes s = s.flatMap utf8EncodeChar := rfl
  unfold readUnicode
  change (rLong >>= fun lift => _ : RM (Option Val)).run st = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 st _ hst]
  simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hp4 : (longLE ((utf8Bytes s).length : Int)).length = 4 := rfl
  erw [hbp]
  by_cases h0 : (utf8Bytes s).length = 0
  · have hs0 : s = [] := by
      have := length_le_flatMap s
      rw [hb] at h0
      exact List.length_eq_zero_iff.mp (by omega)
    subst hs0
    simp only [h0, ne_eq, not_true_eq_false, ite_false]
    erw [hbp]
    have := alloc_ref_run (strObj [] i) fl { data := st.data, pos := st.pos + (longLE ((utf8Bytes []).length : Int)).length, refs := st.refs, heap := st.heap, readable := st.readable, hashed := st.hashed }
    erw [this]
    simp [h0]
    rfl
  · have hne : (utf8Bytes s).length ≠ 0 := h0
    simp only [hne, ne_eq, not_false_eq_true, ite_true]
    have hs2 : ({ st with pos := st.pos + (longLE ((utf8Bytes s).length : Int)).length } : RSt).data.drop
        ({ st with pos := st.pos + (longLE ((utf8Bytes s).length : Int)).length } : RSt).pos = utf8Bytes s ++ rest := by
      show st.data.drop (st.pos + 4) = _
      rw [← List.drop_drop, hst]
      simp [longLE]
    have e2 := Reads.run_bind (rString_reads (utf8Bytes s))
      (fun b' => StateT.bind (liftPy (utf8Decode b' ErrHandler.surrogatepass)) fun s' =>
        StateT.bind (alloc (strObj s' i)) fun v => some <$> rRefIf fl v)
      { st with pos := st.pos + (longLE ((utf8Bytes s).length : Int)).length } rest hs2
    erw [e2]
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    rw [hb] at *
    erw [hbr, show utf8Decode (s.flatMap utf8EncodeChar) .surrogatepass = .ok s from hdec, hlp]
    simp only [bind, Except.bind]
    have := alloc_ref_run (strObj s i) fl { st with pos := st.pos + (longLE ((s.flatMap utf8EncodeChar).length : Int)).length + (s.flatMap utf8EncodeChar).length }
    erw [this]
    simp [longLE, Nat.add_assoc, utf8Bytes]
    try omega

theorem rObject_unicode (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (f i : Bool)
    (hc : (c = 117 ∧ f = false ∧ i = false) ∨ (c = 245 ∧ f = true ∧ i = false) ∨
      (c = 116 ∧ f = false ∧ i = true) ∨ (c = 244 ∧ f = true ∧ i = true))
    (s : Str) (hs : ∀ x ∈ s, x ≤ maxUnicode) (hl : ((utf8Bytes s).length : Int) ≤ size32Max)
    (st : RSt) (rest : List Nat)
    (hst : st.data.drop st.pos = c :: (longLE (utf8Bytes s).length ++ (utf8Bytes s ++ rest))) :
    (rObject cfg (fuel + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + 5 + (utf8Bytes s).length, heap := st.heap ++ [strObj s i], refs := if f then st.refs ++ [some (.ref st.heap.length)] else st.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hs' : ({ st with pos := st.pos + 1 } : RSt).data.drop ({ st with pos := st.pos + 1 } : RSt).pos =
      longLE (utf8Bytes s).length ++ (utf8Bytes s ++ rest) := by
    show st.data.drop (st.pos + 1) = _
    rw [drop_succ_of st _ _ hst]
  rcases hc with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run st _ _ hst (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := unicodeBody false false s hs hl { st with pos := st.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run st _ _ hst (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := unicodeBody true false s hs hl { st with pos := st.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run st _ _ hst (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := unicodeBody false true s hs hl { st with pos := st.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run st _ _ hst (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := unicodeBody true true s hs hl { st with pos := st.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem roundtrip_unicode (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (s : Str) (interned : Bool)
    (hx : h.get a = .str s interned) (hs : ∀ c ∈ s, c ≤ 0x10FFFF)
    (hl : (s.length : Int) ≤ size32Max) (hu : ((utf8Bytes s).length : Int) ≤ size32Max)
    (version : Int) (hna : ¬ (4 ≤ version ∧ isAscii s = true)) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧
      loadsCore cfg D = .ok (.ref 0, [strObj s (decide (3 ≤ version) && interned)]) := by
  obtain ⟨f, hf, hd⟩ := dumps_str wcfg h a s interned hx hs hl hu version ac hst
  refine ⟨_, hd, ?_⟩
  have hna' : ¬ (version ≥ 4 ∧ isAscii s = true) := hna
  have hpay : strPayload version s = longLE (utf8Bytes s).length ++ utf8Bytes s := by
    unfold strPayload; simp [hna']
  have hmn : ∀ c, (4 * (c :: (longLE (utf8Bytes s).length ++ utf8Bytes s)).length + 7) ≥ 1 := by
    intro c; simp
  rw [hpay]
  by_cases h3 : 3 ≤ version ∧ interned = true
  · have hcode : strCode version interned s = 116 := by
      unfold strCode; simp [hna', h3]
    rw [hcode]
    have e : (decide (3 ≤ version) && interned) = true := by simp [h3]
    rw [e]
    rcases hf with rfl | rfl
    · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_unicode cfg fuel 0 (by simp [maxDepth]) 116 false true
        (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))) s hs hu { data := (116 + 0) :: (longLE (utf8Bytes s).length ++ utf8Bytes s) } [] (by simp))
    · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_unicode cfg fuel 0 (by simp [maxDepth]) 244 true true
        (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))) s hs hu { data := (116 + 128) :: (longLE (utf8Bytes s).length ++ utf8Bytes s) } [] (by simp))
  · have hcode : strCode version interned s = 117 := by
      unfold strCode
      rw [if_neg hna', if_neg h3]
    rw [hcode]
    have e : (decide (3 ≤ version) && interned) = false := by
      by_cases h4 : 3 ≤ version <;> by_cases h5 : interned = true <;> simp_all
    rw [e]
    rcases hf with rfl | rfl
    · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_unicode cfg fuel 0 (by simp [maxDepth]) 117 false false
        (Or.inl ⟨rfl, rfl, rfl⟩) s hs hu { data := (117 + 0) :: (longLE (utf8Bytes s).length ++ utf8Bytes s) } [] (by simp))
    · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_unicode cfg fuel 0 (by simp [maxDepth]) 245 true false
        (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)) s hs hu { data := (117 + 128) :: (longLE (utf8Bytes s).length ++ utf8Bytes s) } [] (by simp))

/-- **`str` through `t` and `u`.** `TYPE_UNICODE` (`u`, or `0xf5` with `FLAG_REF`) and `TYPE_INTERNED` (`t`, or
`0xf4`) with a 32-bit byte count and the UTF-8 (`surrogatepass`) bytes of a string of code points read one new `str`
holding that string, interned for `t`, consuming `5 + n` bytes and registering it exactly when `FLAG_REF` is set;
the code points are any up to `0x10FFFF`, **lone surrogates included**. And `marshal.loads (marshal.dumps s) = s` for
every `str` that the writer does not write as ASCII (every `str` at versions 0 to 3, a non-ASCII one from version 4),
at every version: the heap read is exactly the `str`, at address `0`, interned only if it was written with `t`
(from version 3, for an interned `str`). With `marshal-leaf-roundtrips`, which has the ASCII strings of version 4
and later, every `str` round-trips. -/
def ReaderStr : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (f i : Bool),
    ((c = 117 ∧ f = false ∧ i = false) ∨ (c = 245 ∧ f = true ∧ i = false) ∨
      (c = 116 ∧ f = false ∧ i = true) ∨ (c = 244 ∧ f = true ∧ i = true)) →
    ∀ (s : UnicodeObj.Str), (∀ x ∈ s, x ≤ UnicodeObj.maxUnicode) → ((utf8Bytes s).length : Int) ≤ size32Max →
    ∀ (st : RSt) (rest : List Nat),
    st.data.drop st.pos = c :: (longLE (utf8Bytes s).length ++ (utf8Bytes s ++ rest)) →
    (rObject cfg (fuel + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + 5 + (utf8Bytes s).length, heap := st.heap ++ [strObj s i],
                refs := if f then st.refs ++ [some (.ref st.heap.length)] else st.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (s : UnicodeObj.Str) (interned : Bool),
    h.get a = .str s interned → (∀ c ∈ s, c ≤ 0x10FFFF) → (s.length : Int) ≤ size32Max →
    ((utf8Bytes s).length : Int) ≤ size32Max → ∀ (version : Int), ¬ (4 ≤ version ∧ isAscii s = true) →
    ∀ (ac : Bool), 1 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧
      loadsCore cfg D = .ok (.ref 0, [strObj s (decide (3 ≤ version) && interned)]))

theorem readerStr_proven : ReaderStr :=
  ⟨fun cfg fuel depth hd c f i hc s hs hl st rest hst =>
     rObject_unicode cfg fuel depth hd c f i hc s hs hl st rest hst,
   fun wcfg cfg h a s interned hx hs hl hu version hna ac hst =>
     roundtrip_unicode wcfg cfg h a s interned hx hs hl hu version hna ac hst⟩

end PyLean.Pickle.Marshal
