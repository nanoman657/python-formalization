import PyLean.Pickle.Marshal.Entry

/-!
# `r_object`: what each type code reads

Statements about `r_object` (marshal.c:1199-1783) for **every** input of a type code, not for one
example: the table of accepted codes (any other low seven bits are the unknown-type-code error), the
five singletons (`FLAG_REF` does not register them), and the byte string (`TYPE_STRING`) and
binary float (`TYPE_BINARY_FLOAT`) payloads with and without `FLAG_REF`.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- The type codes `r_object` accepts, without `FLAG_REF` (marshal.c:1199-1783). -/
def typeCodes : List Nat :=
  [48, 78, 83, 46, 70, 84, 105, 73, 108, 102, 103, 120, 121, 115, 65, 97, 90, 122, 116, 117, 41, 40, 91,
   123, 125, 60, 62, 99, 114, 58]

theorem rObject_unknown (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt)
    (c : Nat) (rest : List Nat) (hc : c < 256) (hs : s.data.drop s.pos = c :: rest)
    (hn : c % 128 ∉ typeCodes) :
    (rObject cfg (fuel + 1) depth).run s = .error (.valueError "bad marshal data (unknown type code)") := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs hc]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind]
  generalize c % 128 = t at hn ⊢
  repeat' split
  all_goals first
    | rfl
    | (exfalso; simp_all [typeCodes])

/-- An atom: its code, with or without `FLAG_REF`, reads that value and one byte, and registers nothing. -/
theorem rObject_atom (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt)
    (c : Nat) (rest : List Nat) (hs : s.data.drop s.pos = c :: rest) (v : Val)
    (hv : (c % 128 = 78 ∧ v = .none) ∨ (c % 128 = 83 ∧ v = .stopIter) ∨ (c % 128 = 46 ∧ v = .ellipsis) ∨
      (c % 128 = 70 ∧ v = .false) ∨ (c % 128 = 84 ∧ v = .true)) (hc : c < 256) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some v, { s with pos := s.pos + 1 }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs hc]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind]
  rcases hv with ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩ <;> rw [h] <;> rfl

theorem bytesBody (fl : Bool) (b : List Nat) (hl : (b.length : Int) ≤ size32Max) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE b.length ++ (b ++ rest)) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "bytes object") fun n =>
      StateT.bind (rString n) fun b' => StateT.bind (alloc (Obj.bytes b')) fun v =>
        some <$> rRefIf fl v : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4 + b.length, heap := s.heap ++ [.bytes b], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hlo : -(2 ^ 31) ≤ (b.length : Int) ∧ (b.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (b.length : Int) "bytes object" = (pure b.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((b.length : Int) < 0 ∨ (b.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have e1 := Reads.run_bind (rLong_reads (b.length : Int) hlo.1 hlo.2)
    (fun lift => StateT.bind (checkSize lift "bytes object") fun n =>
      StateT.bind (rString n) fun b' => StateT.bind (alloc (Obj.bytes b')) fun v => some <$> rRefIf fl v)
    s (b ++ rest) hs
  erw [e1]
  rw [hcs]
  have hs2 : ({ s with pos := s.pos + (longLE b.length).length } : RSt).data.drop
      ({ s with pos := s.pos + (longLE b.length).length } : RSt).pos = b ++ rest := by
    show s.data.drop (s.pos + 4) = _
    rw [← List.drop_drop, hs]
    simp [longLE]
  have e2 := Reads.run_bind (rString_reads b)
    (fun b' => StateT.bind (alloc (Obj.bytes b')) fun v => some <$> rRefIf fl v)
    { s with pos := s.pos + (longLE b.length).length } rest hs2
  erw [e2]
  have := alloc_ref_run (Obj.bytes b) fl { s with pos := s.pos + (longLE b.length).length + b.length }
  erw [this]
  simp [longLE, Nat.add_assoc]

theorem rObject_bytes (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (f : Bool) (b : List Nat)
    (hl : (b.length : Int) ≤ size32Max) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = (if f then 243 else 115) :: (longLE b.length ++ (b ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + b.length, heap := s.heap ++ [.bytes b],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  cases f <;> simp only [Bool.false_eq_true, ite_false, ite_true] at hs
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := bytesBody false b hl { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := bytesBody true b hl { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]

theorem asciiBody (fl i : Bool) (b : List Nat) (hlen : b.length < 256) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = b.length :: (b ++ rest)) :
    (StateT.bind rByte fun n => readAscii fl n i : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 1 + b.length, heap := s.heap ++ [strObj b i], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have e1 := rByte_run s b.length (b ++ rest) hs hlen
  have hs2 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = b ++ rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  have e2 := Reads.run_bind (rString_reads b)
    (fun b' => StateT.bind (alloc (strObj b' i)) fun v => some <$> rRefIf fl v)
    { s with pos := s.pos + 1 } rest hs2
  show (rByte >>= fun n => readAscii fl n i).run s = _
  rw [StateT.run_bind, e1]
  show (readAscii fl b.length i).run { s with pos := s.pos + 1 } = _
  unfold readAscii
  erw [e2]
  have := alloc_ref_run (strObj b i) fl { s with pos := s.pos + 1 + b.length }
  erw [this]
  try simp [Nat.add_assoc]

theorem floatBody (fl : Bool) (x : Binary64.F64) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = leBytes8 x ++ rest) :
    (StateT.bind rFloatBin fun x' => StateT.bind (alloc (Obj.float x')) fun v => some <$> rRefIf fl v :
      RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 8, heap := s.heap ++ [.float x], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have e1 := Reads.run_bind (rFloatBin_reads x)
    (fun x' => StateT.bind (alloc (Obj.float x')) fun v => some <$> rRefIf fl v) s rest hs
  erw [e1]
  have := alloc_ref_run (Obj.float x) fl { s with pos := s.pos + (leBytes8 x).length }
  erw [this]
  simp [leBytes8]

theorem rObject_ascii (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (f i : Bool)
    (hc : (c = 122 ∧ f = false ∧ i = false) ∨ (c = 250 ∧ f = true ∧ i = false) ∨
      (c = 90 ∧ f = false ∧ i = true) ∨ (c = 218 ∧ f = true ∧ i = true))
    (b : List Nat) (hlen : b.length < 256) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: b.length :: (b ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 2 + b.length, heap := s.heap ++ [strObj b i],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rcases hc with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiBody false false b hlen { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiBody true false b hlen { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiBody false true b hlen { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := asciiBody true true b hlen { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]

theorem rObject_binfloat (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (f : Bool)
    (hc : (c = 103 ∧ f = false) ∨ (c = 231 ∧ f = true)) (x : Binary64.F64) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: (leBytes8 x ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 9, heap := s.heap ++ [.float x],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := floatBody false x { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := floatBody true x { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]

/-- **What `r_object` does for a type code** (marshal.c:1199-1783), for every input. Below the depth limit and
with a byte left:
* a code whose low seven bits are none of the thirty `typeCodes` is `ValueError: bad marshal data (unknown type
  code)`, whatever the byte after it, and whatever the fuel (`FLAG_REF` only adds 128);
* `N`, `S`, `.`, `F`, `T`, with or without `FLAG_REF`, read exactly that byte, give `None`,
  `StopIteration`, `Ellipsis`, `False`, `True`, and register nothing in the reference list.
The payload of the other codes is stated per family elsewhere (`marshal-reader-ints`, `-long64`, `-floats`, `-bytes`,
`marshal-r-ref`, the int round trip);
* `TYPE_STRING` (`s`, or `0xf3` with `FLAG_REF`) with a 32-bit length and that many bytes reads one new `bytes`
  object with those bytes (from any heap and reference list), consuming the 5 header bytes and the payload, and
  registers it in the reference list exactly when `FLAG_REF` is set;
* a short ASCII string (`z`, `Z`, and with `FLAG_REF` `0xfa`, `0xda`) with its one-byte length reads one new `str`
  (interned for `Z`, and for the cached one-character and empty strings), registered exactly when `FLAG_REF` is set;
* a binary float (`g`, or `0xe7`) reads the eight little-endian bytes as one new `float`, registered exactly when
  `FLAG_REF` is set. -/
def RObjectTypeCodes : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (c : Nat) (rest : List Nat),
    c < 256 → s.data.drop s.pos = c :: rest → c % 128 ∉ typeCodes →
    (rObject cfg (fuel + 1) depth).run s = .error (.valueError "bad marshal data (unknown type code)")) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (c : Nat) (rest : List Nat),
    s.data.drop s.pos = c :: rest → ∀ v : Val,
    ((c % 128 = 78 ∧ v = .none) ∨ (c % 128 = 83 ∧ v = .stopIter) ∨ (c % 128 = 46 ∧ v = .ellipsis) ∨
      (c % 128 = 70 ∧ v = .false) ∨ (c % 128 = 84 ∧ v = .true)) → c < 256 →
    (rObject cfg (fuel + 1) depth).run s = .ok (some v, { s with pos := s.pos + 1 })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (f : Bool) (b : List Nat),
    (b.length : Int) ≤ size32Max → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = (if f then 243 else 115) :: (longLE b.length ++ (b ++ rest)) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + b.length, heap := s.heap ++ [.bytes b],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (f i : Bool),
    ((c = 122 ∧ f = false ∧ i = false) ∨ (c = 250 ∧ f = true ∧ i = false) ∨
      (c = 90 ∧ f = false ∧ i = true) ∨ (c = 218 ∧ f = true ∧ i = true)) →
    ∀ (b : List Nat), b.length < 256 → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: b.length :: (b ++ rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 2 + b.length, heap := s.heap ++ [strObj b i],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (f : Bool),
    ((c = 103 ∧ f = false) ∨ (c = 231 ∧ f = true)) → ∀ (x : Binary64.F64) (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (leBytes8 x ++ rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 9, heap := s.heap ++ [.float x],
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }))

theorem rObjectTypeCodes_proven : RObjectTypeCodes :=
  ⟨fun cfg fuel depth hd s c rest hc hs hn => rObject_unknown cfg fuel depth hd s c rest hc hs hn,
   fun cfg fuel depth hd s c rest hs v hv hc => rObject_atom cfg fuel depth hd s c rest hs v hv hc,
   fun cfg fuel depth hd f b hl s rest hs => rObject_bytes cfg fuel depth hd f b hl s rest hs,
   fun cfg fuel depth hd c f i hc b hlen s rest hs => rObject_ascii cfg fuel depth hd c f i hc b hlen s rest hs,
   fun cfg fuel depth hd c f hc x s rest hs => rObject_binfloat cfg fuel depth hd c f hc x s rest hs⟩

end PyLean.Pickle.Marshal
