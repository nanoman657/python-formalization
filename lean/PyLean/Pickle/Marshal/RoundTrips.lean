import PyLean.Pickle.Marshal.ReaderTypes
import PyLean.Pickle.Marshal.WriterTypes
import PyLean.Pickle.Marshal.WriterContainers

/-!
# Round trips for leaf objects

`marshal.loads (marshal.dumps v) = v` for `bytes`, binary `float` and short ASCII `str` objects, for every
value, every version the type is written at, every sharing (`FLAG_REF` or not) and every reader configuration:
the heap read is exactly the object, at address `0`, and the result is that address. (Ints are
`marshal-int-roundtrip`.)
-/

namespace PyLean.Pickle.Marshal
open PyLean

theorem loads_of_rObject (cfg : Cfg) (D : List Nat) (v : Val) (s' : RSt)
    (h : ∀ fuel, (rObject cfg (fuel + 1) 0).run { data := D } = .ok (some v, s')) :
    loadsCore cfg D = .ok (v, s'.heap) := by
  unfold loadsCore readObjectCore loadsFuel
  rw [show 4 * D.length + 8 = (4 * D.length + 7) + 1 by omega]
  simp only [StateT.run_bind]
  rw [h]
  rfl

theorem roundtrip_bytes (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (b : List Nat) (hx : h.get a = .bytes b)
    (hb : ∀ c ∈ b, c < 256) (hl : (b.length : Int) ≤ size32Max) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.bytes b]) := by
  refine ⟨_, dumps_bytes wcfg h a b hx hb hl version ac hst, ?_⟩
  by_cases hc : 3 ≤ version ∧ wcfg.unique (.ref a) = false
  · simp only [hc, and_self, ite_true]
    exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_bytes cfg fuel 0 (by simp [maxDepth]) true b hl
      { data := (115 + 128) :: (longLE b.length ++ b) } [] (by simp))
  · simp only [hc, ite_false]
    exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_bytes cfg fuel 0 (by simp [maxDepth]) false b hl
      { data := (115 + 0) :: (longLE b.length ++ b) } [] (by simp))

theorem roundtrip_float (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (x : Binary64.F64) (hx : h.get a = .float x)
    (version : Int) (hv : 1 < version) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.float x]) := by
  refine ⟨_, dumps_float wcfg h a x hx version hv ac hst, ?_⟩
  by_cases hc : 3 ≤ version ∧ wcfg.unique (.ref a) = false
  · simp only [hc, and_self, ite_true]
    exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_binfloat cfg fuel 0 (by simp [maxDepth]) (103 + 128) true
      (Or.inr ⟨rfl, rfl⟩) x { data := (103 + 128) :: leBytes8 x } [] (by simp))
  · simp only [hc, ite_false]
    exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_binfloat cfg fuel 0 (by simp [maxDepth]) (103 + 0) false
      (Or.inl ⟨rfl, rfl⟩) x { data := (103 + 0) :: leBytes8 x } [] (by simp))

theorem utf8Bytes_ascii (s : List Nat) (h : isAscii s = true) : utf8Bytes s = s := by
  induction s with
  | nil => simp [utf8Bytes]
  | cons c cs ih =>
    have hc : c < 128 := by
      simp only [isAscii, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h; exact h.1
    have hcs : isAscii cs = true := by
      simp only [isAscii, List.all_cons, Bool.and_eq_true] at h; exact h.2
    have := ih hcs
    simp only [utf8Bytes, List.flatMap_cons] at this ⊢
    rw [this]
    simp [UnicodeObj.utf8EncodeChar, hc]

theorem roundtrip_ascii (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (s : List Nat) (interned : Bool)
    (hx : h.get a = .str s interned) (hs : ∀ c ∈ s, c ≤ 0x10FFFF) (ha : isAscii s = true) (hlen : s.length < 256)
    (version : Int) (hv : 4 ≤ version) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧
      loadsCore cfg D = .ok (.ref 0, [strObj s interned]) := by
  have hl : (s.length : Int) ≤ size32Max := by simp only [size32Max]; omega
  have hu : ((utf8Bytes s).length : Int) ≤ size32Max := by
    have := utf8Bytes_ascii s ha
    rw [this]; exact hl
  obtain ⟨f, hf, hd⟩ := dumps_str wcfg h a s interned hx hs hl hu version ac hst
  refine ⟨_, hd, ?_⟩
  have hcode : strCode version interned s = if interned then 90 else 122 := by
    unfold strCode; simp [hv, ha, hlen]
  have hpay : strPayload version s = s.length :: s := by
    unfold strPayload; simp [hv, ha, hlen]
  rw [hcode, hpay]
  rcases hf with rfl | rfl <;> cases interned <;> simp only [Bool.false_eq_true, ite_false, ite_true]
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_ascii cfg fuel 0 (by simp [maxDepth]) 122 false false
      (Or.inl ⟨rfl, rfl, rfl⟩) s hlen { data := (122 + 0) :: s.length :: s } [] (by simp))
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_ascii cfg fuel 0 (by simp [maxDepth]) 90 false true
      (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))) s hlen { data := (90 + 0) :: s.length :: s } [] (by simp))
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_ascii cfg fuel 0 (by simp [maxDepth]) 250 true false
      (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)) s hlen { data := (122 + 128) :: s.length :: s } [] (by simp))
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_ascii cfg fuel 0 (by simp [maxDepth]) 218 true true
      (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))) s hlen { data := (90 + 128) :: s.length :: s } [] (by simp))

theorem roundtrip_atom (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (hst : 1 ≤ wcfg.stack)
    (v : Val) (c : Nat) (hv : (v = .none ∧ c = 78) ∨ (v = .stopIter ∧ c = 83) ∨ (v = .ellipsis ∧ c = 46) ∨
      (v = .false ∧ c = 70) ∨ (v = .true ∧ c = 84)) :
    dumpsCore wcfg h v version ac = .ok [c] ∧ loadsCore cfg [c] = .ok (v, []) := by
  refine ⟨dumps_atom wcfg h v version ac hst c (by rcases hv with h | h | h | h | h <;> simp [h]), ?_⟩
  have hc : c < 256 := by rcases hv with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ <;> omega
  have hv' : (c % 128 = 78 ∧ v = .none) ∨ (c % 128 = 83 ∧ v = .stopIter) ∨ (c % 128 = 46 ∧ v = .ellipsis) ∨
      (c % 128 = 70 ∧ v = .false) ∨ (c % 128 = 84 ∧ v = .true) := by
    rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> subst h2 <;> simp [h1]
  exact loads_of_rObject cfg [c] v _ (fun fuel => rObject_atom cfg fuel 0 (by simp [maxDepth]) { data := [c] } c []
    (by simp) v hv' hc)


theorem complexBody (fl : Bool) (re im : Binary64.F64) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = leBytes8 re ++ (leBytes8 im ++ rest)) :
    (StateT.bind rFloatBin fun r => StateT.bind rFloatBin fun i => StateT.bind (alloc (Obj.complex r i)) fun v =>
      some <$> rRefIf fl v : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 16, heap := s.heap ++ [.complex re im], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have e1 := Reads.run_bind (rFloatBin_reads re)
    (fun r => StateT.bind rFloatBin fun i => StateT.bind (alloc (Obj.complex r i)) fun v => some <$> rRefIf fl v) s
    (leBytes8 im ++ rest) hs
  erw [e1]
  have hs2 : ({ s with pos := s.pos + (leBytes8 re).length } : RSt).data.drop
      ({ s with pos := s.pos + (leBytes8 re).length } : RSt).pos = leBytes8 im ++ rest := by
    show s.data.drop (s.pos + (leBytes8 re).length) = _
    rw [← List.drop_drop, hs, List.drop_left]
  have e2 := Reads.run_bind (rFloatBin_reads im)
    (fun i => StateT.bind (alloc (Obj.complex re i)) fun v => some <$> rRefIf fl v)
    { s with pos := s.pos + (leBytes8 re).length } rest hs2
  erw [e2]
  have := alloc_ref_run (Obj.complex re im) fl { s with pos := s.pos + (leBytes8 re).length + (leBytes8 im).length }
  erw [this]
  simp [leBytes8]
  try omega

theorem rObject_complex (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (f : Bool)
    (hc : (c = 121 ∧ f = false) ∨ (c = 249 ∧ f = true)) (re im : Binary64.F64) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: (leBytes8 re ++ (leBytes8 im ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 17, heap := s.heap ++ [.complex re im], refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := complexBody false re im { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := complexBody true re im { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]

theorem roundtrip_complex (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (re im : Binary64.F64)
    (hx : h.get a = .complex re im) (version : Int) (hv : 1 < version) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.complex re im]) := by
  refine ⟨_, dumps_complex wcfg h a re im hx version hv ac hst, ?_⟩
  by_cases hc : 3 ≤ version ∧ wcfg.unique (.ref a) = false
  · simp only [hc, and_self, ite_true]
    exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_complex cfg fuel 0 (by simp [maxDepth]) (121 + 128) true
      (Or.inr ⟨rfl, rfl⟩) re im { data := (121 + 128) :: (leBytes8 re ++ leBytes8 im) } [] (by simp))
  · simp only [hc, ite_false]
    exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_complex cfg fuel 0 (by simp [maxDepth]) (121 + 0) false
      (Or.inl ⟨rfl, rfl⟩) re im { data := (121 + 0) :: (leBytes8 re ++ leBytes8 im) } [] (by simp))


theorem asciiLongBody (fl i : Bool) (b : List Nat) (hl : (b.length : Int) ≤ size32Max) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE b.length ++ (b ++ rest)) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "string") fun n => readAscii fl n i : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4 + b.length, heap := s.heap ++ [strObj b i], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hlo : -(2 ^ 31) ≤ (b.length : Int) ∧ (b.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (b.length : Int) "string" = (pure b.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((b.length : Int) < 0 ∨ (b.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have e1 := Reads.run_bind (rLong_reads (b.length : Int) hlo.1 hlo.2)
    (fun lift => StateT.bind (checkSize lift "string") fun n => readAscii fl n i) s (b ++ rest) hs
  erw [e1]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hs2 : ({ s with pos := s.pos + (longLE b.length).length } : RSt).data.drop
      ({ s with pos := s.pos + (longLE b.length).length } : RSt).pos = b ++ rest := by
    show s.data.drop (s.pos + 4) = _
    rw [← List.drop_drop, hs]
    simp [longLE]
  have e2 := Reads.run_bind (rString_reads b)
    (fun b' => StateT.bind (alloc (strObj b' i)) fun v => some <$> rRefIf fl v)
    { s with pos := s.pos + (longLE b.length).length } rest hs2
  unfold readAscii
  erw [e2]
  have := alloc_ref_run (strObj b i) fl { s with pos := s.pos + (longLE b.length).length + b.length }
  erw [this]
  simp [longLE, Nat.add_assoc]
  try omega

theorem rObject_asciiLong (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (f i : Bool)
    (hc : (c = 97 ∧ f = false ∧ i = false) ∨ (c = 225 ∧ f = true ∧ i = false) ∨
      (c = 65 ∧ f = false ∧ i = true) ∨ (c = 193 ∧ f = true ∧ i = true))
    (b : List Nat) (hl : (b.length : Int) ≤ size32Max) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: (longLE b.length ++ (b ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + b.length, heap := s.heap ++ [strObj b i], refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rcases hc with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiLongBody false false b hl { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiLongBody true false b hl { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiLongBody false true b hl { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiLongBody true true b hl { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem roundtrip_asciiLong (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (s : List Nat) (interned : Bool)
    (hx : h.get a = .str s interned) (hs : ∀ c ∈ s, c ≤ 0x10FFFF) (ha : isAscii s = true) (hlen : 256 ≤ s.length)
    (hl : (s.length : Int) ≤ size32Max) (version : Int) (hv : 4 ≤ version) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧
      loadsCore cfg D = .ok (.ref 0, [strObj s interned]) := by
  have hu : ((utf8Bytes s).length : Int) ≤ size32Max := by
    rw [utf8Bytes_ascii s ha]; exact hl
  obtain ⟨f, hf, hd⟩ := dumps_str wcfg h a s interned hx hs hl hu version ac hst
  refine ⟨_, hd, ?_⟩
  have hlt : ¬ s.length < 256 := by omega
  have hcode : strCode version interned s = if interned then 65 else 97 := by
    unfold strCode; simp [hv, ha, hlt]
  have hpay : strPayload version s = longLE s.length ++ s := by
    unfold strPayload; simp [hv, ha, hlt]
  rw [hcode, hpay]
  rcases hf with rfl | rfl <;> cases interned <;> simp only [Bool.false_eq_true, ite_false, ite_true]
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_asciiLong cfg fuel 0 (by simp [maxDepth]) 97 false false
      (Or.inl ⟨rfl, rfl, rfl⟩) s hl { data := (97 + 0) :: (longLE s.length ++ s) } [] (by simp))
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_asciiLong cfg fuel 0 (by simp [maxDepth]) 65 false true
      (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))) s hl { data := (65 + 0) :: (longLE s.length ++ s) } [] (by simp))
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_asciiLong cfg fuel 0 (by simp [maxDepth]) 225 true false
      (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)) s hl { data := (97 + 128) :: (longLE s.length ++ s) } [] (by simp))
  · exact loads_of_rObject cfg _ _ _ (fun fuel => rObject_asciiLong cfg fuel 0 (by simp [maxDepth]) 193 true true
      (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))) s hl { data := (65 + 128) :: (longLE s.length ++ s) } [] (by simp))

/-- **Round trips of leaf objects.** `marshal.loads (marshal.dumps v) = v` for the five atoms (at every version
and for every reader configuration: the result is the atom and nothing is allocated), and for `bytes`, binary `float`
(from version 2) and short ASCII `str` (from version 4) objects of every value, every version they are written at
and every sharing, and every reader configuration: the heap read is exactly the object, at address `0`; binary
`complex` (`y`, `0xf9`) and long ASCII `str` (`a`, `A`, from 256 characters) are also read/round-tripped for every pair of doubles, with and without `FLAG_REF`. -/
def LeafRoundTrips : Prop :=
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool), 1 ≤ wcfg.stack → ∀ (v : Val) (c : Nat),
    ((v = .none ∧ c = 78) ∨ (v = .stopIter ∧ c = 83) ∨ (v = .ellipsis ∧ c = 46) ∨
      (v = .false ∧ c = 70) ∨ (v = .true ∧ c = 84)) →
    dumpsCore wcfg h v version ac = .ok [c] ∧ loadsCore cfg [c] = .ok (v, [])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (b : List Nat), h.get a = .bytes b → (∀ c ∈ b, c < 256) →
    (b.length : Int) ≤ size32Max → ∀ (version : Int) (ac : Bool), 1 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.bytes b])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (x : Binary64.F64), h.get a = .float x → ∀ (version : Int),
    1 < version → ∀ (ac : Bool), 1 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.float x])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (s : List Nat) (interned : Bool), h.get a = .str s interned →
    (∀ c ∈ s, c ≤ 0x10FFFF) → isAscii s = true → s.length < 256 → ∀ (version : Int), 4 ≤ version →
    ∀ (ac : Bool), 1 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [strObj s interned])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (re im : Binary64.F64), h.get a = .complex re im →
    ∀ (version : Int), 1 < version → ∀ (ac : Bool), 1 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.complex re im])) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (f : Bool),
    ((c = 121 ∧ f = false) ∨ (c = 249 ∧ f = true)) → ∀ (re im : Binary64.F64) (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (leBytes8 re ++ (leBytes8 im ++ rest)) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 17, heap := s.heap ++ [.complex re im],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (s : List Nat) (interned : Bool), h.get a = .str s interned →
    (∀ c ∈ s, c ≤ 0x10FFFF) → isAscii s = true → 256 ≤ s.length → (s.length : Int) ≤ size32Max →
    ∀ (version : Int), 4 ≤ version → ∀ (ac : Bool), 1 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [strObj s interned]))

theorem leafRoundTrips_proven : LeafRoundTrips :=
  ⟨fun wcfg cfg h version ac hst v c hv => roundtrip_atom wcfg cfg h version ac hst v c hv,
   fun wcfg cfg h a b hx hb hl version ac hst => roundtrip_bytes wcfg cfg h a b hx hb hl version ac hst,
   fun wcfg cfg h a x hx version hv ac hst => roundtrip_float wcfg cfg h a x hx version hv ac hst,
   fun wcfg cfg h a s i hx hs ha hlen version hv ac hst =>
     roundtrip_ascii wcfg cfg h a s i hx hs ha hlen version hv ac hst,
   fun wcfg cfg h a re im hx version hv ac hst => roundtrip_complex wcfg cfg h a re im hx version hv ac hst,
   fun cfg fuel depth hd c f hc re im s rest hs => rObject_complex cfg fuel depth hd c f hc re im s rest hs,
   fun wcfg cfg h a s i hx hs ha hlen hl version hv ac hst =>
     roundtrip_asciiLong wcfg cfg h a s i hx hs ha hlen hl version hv ac hst⟩

end PyLean.Pickle.Marshal
