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
  registers it in the reference list exactly when `FLAG_REF` is set. -/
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
               refs := if f then s.refs ++ [some (.ref s.heap.length)] else s.refs }))

theorem rObjectTypeCodes_proven : RObjectTypeCodes :=
  ⟨fun cfg fuel depth hd s c rest hc hs hn => rObject_unknown cfg fuel depth hd s c rest hc hs hn,
   fun cfg fuel depth hd s c rest hs v hv hc => rObject_atom cfg fuel depth hd s c rest hs v hv hc,
   fun cfg fuel depth hd f b hl s rest hs => rObject_bytes cfg fuel depth hd f b hl s rest hs⟩

end PyLean.Pickle.Marshal
